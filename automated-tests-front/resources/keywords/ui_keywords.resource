*** Settings ***
Documentation    Keywords reutilizáveis para testes de UI
Library          SeleniumLibrary
Resource         variables/base.resource
Resource         variables/variables.resource

*** Keywords ***
Open Cinema App
    [Documentation]    Abre o navegador e acessa a aplicação Cinema
    Open Browser       ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${IMPLICIT_WAIT}

Login As User
    [Documentation]    Realiza login com credenciais fornecidas
    [Arguments]        ${email}    ${password}
    Go To              ${BASE_URL}/login
    Wait Until Page Contains Element    css=form    timeout=10s
    Input Text         css=input[type="email"]    ${email}
    Input Text         css=input[type="password"]    ${password}
    Click Button       css=button[type="submit"]
    Wait Until Location Does Not Contain    login    timeout=10s

Login As Admin
    [Documentation]    Realiza login como administrador
    Login As User      ${ADMIN_EMAIL}    ${ADMIN_PASSWORD}

Logout User
    [Documentation]    Realiza logout do usuário atual
    Wait Until Element Is Visible    xpath=//button[contains(text(), 'Sair') or contains(text(), 'Logout')]    timeout=5s
    Click Element      xpath=//button[contains(text(), 'Sair') or contains(text(), 'Logout')]
    Wait Until Page Contains Element    css=body    timeout=10s
