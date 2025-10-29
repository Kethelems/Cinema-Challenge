*** Settings ***
Documentation     Test suite for validating theater-related functionalities in the cinema project.   
Resource          ../resources/keywords/theaters.resource
Resource          ../resources/keywords/sessions.resource       

Suite Setup    Start Session

*** Test Cases ***
List Movie Sessions
    [Tags]    api    theaters    sessions    query
    ${movies_response}=    Get All Movies
    ${movie_id}=    Set Variable    ${movies_response.json()['data'][0]['_id']}
    ${response}=    Get Movie Sessions    ${movie_id}
    Should Be Equal As Strings    ${response.status_code}    200

Get Session By ID
    [Tags]    api    theaters    sessions    query
    ${sessions_response}=    Get All Sessions
    ${session_id}=    Set Variable    ${sessions_response.json()['data'][0]['_id']}
    ${response}=    Get Session By ID    ${session_id}
    Status Should Be    200    ${response}
    Dictionary Should Contain Key    ${response.json()['data']}    movie
    Dictionary Should Contain Key    ${response.json()['data']}    theater
    Dictionary Should Contain Key    ${response.json()['data']}    seats

List All Sessions
    [Tags]    api    theaters    sessions    query
    ${response}=    Get All Sessions
    Status Should Be    200    ${response}
    Dictionary Should Contain Key    ${response.json()}    data
    Should Not Be Empty    ${response.json()['data']}

Create New Session With Admin
    [Tags]    api    theaters    sessions    admin
    ${login_response}=    Login User    ${ADMIN_EMAIL}    ${ADMIN_PASSWORD}
    ${token}=    Set Variable    ${login_response.json()['data']['token']}
    ${movies_response}=    Get All Movies
    ${movie_id}=    Set Variable    ${movies_response.json()['data'][0]['_id']}
    ${theaters_response}=    GET    ${BASE_API_URL}/theaters
    ${theater_id}=    Set Variable    ${theaters_response.json()['data'][0]['_id']}
    ${session_data}=    Create Dictionary    movie=${movie_id}    theater=${theater_id}    datetime=2025-12-31T20:00:00.000Z    fullPrice=20    halfPrice=10
    ${response}=    Create Session With Auth    ${token}    ${session_data}
    Status Should Be    201    ${response}
    Dictionary Should Contain Key    ${response.json()['data']}    _id
    Dictionary Should Contain Key    ${response.json()['data']}    seats

Reset Seats With Admin
    [Tags]    api    theaters    admin    validation
    ${login_response}=    Login User    ${ADMIN_EMAIL}    ${ADMIN_PASSWORD}
    ${token}=    Set Variable    ${login_response.json()['data']['token']}
    ${sessions_response}=    Get All Sessions
    ${session_id}=    Set Variable    ${sessions_response.json()['data'][0]['_id']}
    ${response}=    Reset Session Seats    ${token}    ${session_id}
    Status Should Be    200    ${response}
    Dictionary Should Contain Value    ${response.json()}    All seats reset to available status

Try To Create Session With Regular User
    [Tags]    api    theaters    negative    security
    ${login_response}=    Login User    ${USER_EMAIL}    ${USER_PASSWORD}
    ${token}=    Set Variable    ${login_response.json()['data']['token']}
    ${movies_response}=    Get All Movies
    ${movie_id}=    Set Variable    ${movies_response.json()['data'][0]['_id']}
    ${theaters_response}=    GET    ${BASE_API_URL}/theaters
    ${theater_id}=    Set Variable    ${theaters_response.json()['data'][0]['_id']}
    ${session_data}=    Create Dictionary    movie=${movie_id}    theater=${theater_id}    datetime=2025-12-31T21:00:00.000Z    fullPrice=20    halfPrice=10
    ${response}=    Create Session With Auth    ${token}    ${session_data}
    Status Should Be    403    ${response}
    Dictionary Should Contain Value    ${response.json()}    Access denied
