*** Settings ***
Documentation      Test suite for validating reservation functionalities in the cinema project.     
Resource           ../resources/keywords/reservations.resource

Suite Setup    Start Session

*** Test Cases ***
Create Reservation With Valid Data
    [Tags]    api    reservations    creation    positive
    # Login as user
    ${login_response}=    Login User    ${USER_EMAIL}    ${USER_PASSWORD}
    ${token}=    Set Variable    ${login_response.json()['data']['token']}
    
    # Get available session
    ${sessions_response}=    Get All Sessions
    ${sessions_data}=    Set Variable    ${sessions_response.json()['data']}
    ${available_session}=    Set Variable    ${sessions_data[0]}
    ${session_id}=    Set Variable    ${available_session['_id']}
    
    # Create reservation with available seats
    ${seat1}=    Create Dictionary    row=A    number=${2}    type=full
    ${seat2}=    Create Dictionary    row=A    number=${3}    type=full
    ${seats_list}=    Create List    ${seat1}    ${seat2}
    ${reservation_data}=    Create Dictionary
    ...    session=${session_id}
    ...    seats=${seats_list}
    ${response}=    Create Reservation With Auth    ${token}    ${reservation_data}
    
    # Assertions
    Status Should Be    201    ${response}
    Dictionary Should Contain Key    ${response.json()['data']}    _id
    Dictionary Should Contain Key    ${response.json()['data']}    user
    Dictionary Should Contain Key    ${response.json()['data']}    session
    Dictionary Should Contain Key    ${response.json()['data']}    seats

List Reservations
    [Tags]    api    reservations    admin    query
    # Login as admin
    ${login_response}=    Login User    ${ADMIN_EMAIL}    ${ADMIN_PASSWORD}
    ${token}=    Set Variable    ${login_response.json()['data']['token']}
    
    # Get all reservations
    ${response}=    Get All Reservations    ${token}
    
    # Assertions
    Status Should Be    200    ${response}
    Should Be True    len(${response.json()}) >= 0

Try Reserving Occupied Seat
    [Tags]    api    reservations    negative    validation
    ${login_response}=    Login User    ${USER_EMAIL}    ${USER_PASSWORD}
    ${token}=    Set Variable    ${login_response.json()['data']['token']}

    # Create a reservation to occupy seats
    ${seat1}=    Create Dictionary    row=A    number=${8}    type=full
    ${seat2}=    Create Dictionary    row=A    number=${9}    type=full
    ${seats_list}=    Create List    ${seat1}    ${seat2}
    ${sessions_response}=    Get All Sessions
    ${session_id}=    Set Variable    ${sessions_response.json()['data'][0]['_id']}
    ${reservation_data}=    Create Dictionary    session=${session_id}    seats=${seats_list}
    Create Reservation With Auth    ${token}    ${reservation_data}
    
    # Try to reserve the same seats
    ${response}=    Create Reservation With Auth    ${token}    ${reservation_data}
    Status Should Be    400    ${response}
    Dictionary Should Contain Value    ${response.json()}    Seats not available

Get User Reservation Details
    [Tags]    api    reservations    query    positive
    ${login_response}=    Login User    ${USER_EMAIL}    ${USER_PASSWORD}
    ${token}=    Set Variable    ${login_response.json()['data']['token']}

    # Create a reservation
    ${seat1}=    Create Dictionary    row=B    number=${2}    type=full
    ${seats_list}=    Create List    ${seat1}
    ${sessions_response}=    Get All Sessions
    ${session_id}=    Set Variable    ${sessions_response.json()['data'][0]['_id']}
    ${reservation_data}=    Create Dictionary    session=${session_id}    seats=${seats_list}
    ${create_response}=    Create Reservation With Auth    ${token}    ${reservation_data}
    ${reservation_id}=    Set Variable    ${create_response.json()['data']['_id']}
 
    # Get reservation details
    ${response}=    Get Reservation By ID    ${token}    ${reservation_id}
    Status Should Be    200    ${response}
    Dictionary Should Contain Key    ${response.json()['data']}    _id
    Dictionary Should Contain Key    ${response.json()['data']}    seats

Create Reservation Without Authentication
    [Tags]    api    reservations    negative    security
    ${sessions_response}=    Get All Sessions
    ${session_id}=    Set Variable    ${sessions_response.json()['data'][0]['_id']}
    ${seat1}=    Create Dictionary    row=E    number=${1}    type=full
    ${seats_list}=    Create List    ${seat1}
    ${reservation_data}=    Create Dictionary    session=${session_id}    seats=${seats_list}
    ${response}=    Create Reservation    ${reservation_data}
    Status Should Be    401    ${response}
    Dictionary Should Contain Value    ${response.json()}    Authentication required
