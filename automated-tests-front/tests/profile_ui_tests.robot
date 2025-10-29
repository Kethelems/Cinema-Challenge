*** Settings ***
Documentation    Profile UI Tests for Cinema Frontend Application
Library          SeleniumLibrary
Resource         ../resources/ui_keywords.resource
Resource         ../resources/variables/base.resource
Resource         ../resources/variables/variables.resource
Test Setup       Open Cinema App
Test Teardown    Close Browser

*** Variables ***
${PROFILE_USER_EMAIL}    profileuser@example.com

*** Test Cases ***
User Can Access Profile After Login
    [Documentation]    Verifica se usuário consegue acessar perfil após login
    [Tags]             ui    profile    authenticated    positive
    # Fazer login primeiro
    Go To              ${BASE_URL}/login
    Wait Until Page Contains Element    css=form    timeout=10s
    Input Text         css=input[type="email"]    ${PROFILE_USER_EMAIL}
    Input Text         css=input[type="password"]    ${TEST_PASSWORD}
    Click Button       css=button[type="submit"]
    Wait Until Location Does Not Contain    login    timeout=10s
    # Acessar perfil
    Go To              ${BASE_URL}/profile
    Wait Until Page Contains Element    css=body    timeout=10s
    # Deve mostrar dados do perfil
    Page Should Contain    ${TEST_NAME}
    Page Should Contain    ${PROFILE_USER_EMAIL}