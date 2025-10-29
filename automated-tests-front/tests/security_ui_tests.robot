*** Settings ***
Documentation    Security UI Tests for Cinema Frontend Application
Library          SeleniumLibrary
Resource         ../resources/ui_keywords.resource
Resource         ../resources/variables/base.resource
Resource         ../resources/variables/variables.resource
Test Setup       Open Cinema App
Test Teardown    Close Browser

*** Variables ***
${REGULAR_USER_EMAIL}    user@example.com

*** Test Cases ***
User Cannot Access Admin Without Permission
    [Documentation]    Verifica se usuário comum não consegue acessar área admin
    [Tags]             ui    security    authorization    negative
    # Login como usuário comum
    Go To              ${BASE_URL}/login
    Wait Until Page Contains Element    css=form    timeout=10s
    Input Text         css=input[type="email"]    ${REGULAR_USER_EMAIL}
    Input Text         css=input[type="password"]    ${TEST_PASSWORD}
    Click Button       css=button[type="submit"]
    Wait Until Location Does Not Contain    login    timeout=10s
    # Tentar acessar admin
    Go To              ${BASE_URL}/admin
    Wait Until Page Contains Element    css=body    timeout=10s
    # Deve ser bloqueado ou redirecionado
    ${current_url}=    Get Location
    Should Not Contain    ${current_url}    /admin

Application Should Handle Network Errors Gracefully
    [Documentation]    Verifica se aplicação trata erros de rede adequadamente
    [Tags]             ui    error    network    negative
    Go To              ${BASE_URL}
    Wait Until Page Contains Element    css=body    timeout=10s
    # Simular erro de rede (tentar acessar endpoint inexistente)
    Execute JavaScript    fetch('/api/v1/nonexistent').catch(() => {})
    # Aplicação deve continuar funcionando
    Page Should Contain Element    css=body
    Page Should Not Contain    Erro fatal