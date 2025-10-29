*** Settings ***
Documentation      API Keywords for Session Management
Resource           variables/variables.resource
Resource           variables/base.resource
Resource           auth.resource
Resource           movies.resource

*** Keywords ***
Create Movie Session
    [Arguments]    ${session_data}
    ${response}=    POST    ${SESSIONS_ENDPOINT}    json=${session_data}
    RETURN    ${response}

Create Session With Auth
    [Arguments]    ${token}    ${session_data}
    ${headers}=    Create Dictionary    Authorization=Bearer ${token}
    ${response}=    POST   ${SESSIONS_ENDPOINT}    json=${session_data}    headers=${headers}    expected_status=any
    RETURN    ${response}    

Get All Sessions
    ${response}=    GET    ${SESSIONS_ENDPOINT}
    RETURN    ${response}

Get Session By ID
    [Arguments]    ${session_id}
    ${url}=    Replace String    ${SESSIONS_ID_ENDPOINT}    {id}    ${session_id}
    ${response}=    GET    ${url}
    RETURN    ${response}

Reset Session Seats
    [Arguments]    ${token}    ${session_id}
    ${headers}=    Create Dictionary    Authorization=Bearer ${token}
    ${url}=    Replace String    ${RESET_SEATS_ENDPOINT}    {id}    ${session_id}
    ${response}=    PUT    ${url}    headers=${headers}    expected_status=any
    RETURN    ${response}

Delete Session
    [Arguments]    ${session_id}
    ${url}=    Replace String    ${SESSIONS_ID_ENDPOINT}    {id}    ${session_id}
    ${response}=    DELETE    ${url}
    RETURN    ${response}

Get Movie Sessions
    [Arguments]    ${movie_id}=${None}
    ${params}=    Create Dictionary
    Run Keyword If    '${movie_id}' != '${None}'    Set To Dictionary    ${params}    movie=${movie_id}
    ${response}=    GET    ${SESSIONS_ENDPOINT}    params=${params}    expected_status=any
    RETURN    ${response}
