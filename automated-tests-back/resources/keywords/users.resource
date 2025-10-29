*** Settings ***
Documentation      API Keywords for User Management
Resource           ../resources/variables/variables.resource
Resource           ../resources/variables/base.resource
Resource           ../resources/auth.resource

*** Keywords ***
Create User
    [Arguments]    ${user_data}
    ${response}=    Register User    ${user_data['name']}    ${user_data['email']}    password123
    RETURN    ${response}

Get User By ID
    [Arguments]    ${user_id}
    ${admin_login}=    Login User    ${ADMIN_EMAIL}    ${ADMIN_PASSWORD}
    ${token}=    Set Variable    ${admin_login.json()['data']['token']}
    ${headers}=    Create Dictionary    Authorization=Bearer ${token}
    ${url}=    Replace String    ${USERS_ID_ENDPOINT}    {id}    ${user_id}
    ${response}=    GET    ${url}    headers=${headers}    expected_status=any
    RETURN    ${response}

Update User By ID
    [Arguments]    ${user_id}    ${user_data}
    ${admin_login}=    Login User    ${ADMIN_EMAIL}    ${ADMIN_PASSWORD}
    ${token}=    Set Variable    ${admin_login.json()['data']['token']}
    ${headers}=    Create Dictionary    Authorization=Bearer ${token}
    ${url}=    Replace String    ${USERS_ID_ENDPOINT}    {id}    ${user_id}
    ${response}=    PUT    ${url}    json=${user_data}    headers=${headers}    expected_status=any
    RETURN    ${response}

Get All Users
    [Arguments]    ${token}
    ${headers}=    Create Dictionary    Authorization=Bearer ${token}
    ${response}=    GET    ${USERS_ENDPOINT}    headers=${headers}    expected_status=any
    RETURN    ${response}

Update User By Admin
    [Arguments]    ${token}    ${id_usuario}    ${user_data}
    ${headers}=    Create Dictionary    Authorization=Bearer ${token}
    ${url}=    Replace String    ${USERS_ID_ENDPOINT}    {id}    ${id_usuario}
    ${response}=    PUT    ${url}    json=${user_data}    headers=${headers}    expected_status=any
    RETURN    ${response}

Delete User
    [Arguments]    ${token}    ${id_usuario}
    ${headers}=    Create Dictionary    Authorization=Bearer ${token}
    ${url}=    Replace String    ${USERS_ID_ENDPOINT}    {id}    ${id_usuario}
    ${response}=    DELETE    ${url}    headers=${headers}    expected_status=any
    RETURN    ${response}
