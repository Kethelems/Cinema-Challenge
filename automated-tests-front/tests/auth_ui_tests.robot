*** Settings ***
Documentation    Authentication UI Tests for Cinema Frontend Application
Library          SeleniumLibrary
Resource         ../resources/ui_keywords.resource
Resource         ../resources/variables/base.resource
Resource         ../resources/variables/variables.resource
Test Setup       Open Cinema App
Test Teardown    Close Browser

*** Test Cases ***
User Can Register New Account
    [Tags]    ui    auth    registration    positive
    # Gerar email único para evitar conflito
    ${timestamp}=    Get Time    epoch
    ${unique_email}=    Set Variable    testuser${timestamp}@example.com
    
    Go To    ${BASE_URL}/register
    Wait Until Page Contains Element    css=body
    Sleep    2s    # Aguardar carregamento do React
    
    # Campo nome
    ${name_input}=    Run Keyword And Return Status    Page Should Contain Element    css=input[name="name"]
    Run Keyword If    ${name_input}    Input Text    css=input[name="name"]    ${TEST_NAME}
    ...    ELSE    Run Keyword And Ignore Error    Input Text    xpath=//input[@placeholder="Nome" or @placeholder="Name" or contains(@id, "name")]    ${TEST_NAME}
    
    # Campo email (usando email único)
    Input Text    css=input[type="email"]    ${unique_email}
    
    # Campo senha (primeiro input password)
    ${password_inputs}=    Get WebElements    css=input[type="password"]
    Input Text    ${password_inputs}[0]    ${TEST_PASSWORD}
    
    # Campo confirmar senha (segundo input password)
    Input Text    ${password_inputs}[1]    ${TEST_PASSWORD}
    
    # Botão de submit
    ${submit_button}=    Run Keyword And Return Status    Page Should Contain Element    css=button[type="submit"]
    Run Keyword If    ${submit_button}    Click Button    css=button[type="submit"]
    ...    ELSE    Click Element    xpath=//button[contains(text(), 'Cadastrar') or contains(text(), 'Registrar') or contains(text(), 'Sign Up')]
    
    # Verificar se saiu da página de registro
    Sleep    3s    # Aguardar processamento
    ${current_url}=    Get Location
    Should Not Contain    ${current_url}    register
    
    # Salvar email para usar em outros testes
    Set Global Variable    ${TEST_EMAIL}    ${unique_email}

User Can Login With Valid Credentials
    [Tags]    ui    auth    login    positive
    # Usar usuário existente conhecido
    ${existing_email}=    Set Variable    testuser@example.com
    
    Go To    ${BASE_URL}/login
    Wait Until Page Contains Element    css=body
    Sleep    2s    # Aguardar carregamento do React
    
    # Campo email
    Input Text    css=input[type="email"]    ${existing_email}
    
    # Campo senha
    Input Text    css=input[type="password"]    ${TEST_PASSWORD}
    
    # Botão de login
    ${submit_button}=    Run Keyword And Return Status    Page Should Contain Element    css=button[type="submit"]
    Run Keyword If    ${submit_button}    Click Button    css=button[type="submit"]
    ...    ELSE    Click Element    xpath=//button[contains(text(), 'Entrar') or contains(text(), 'Login') or contains(text(), 'Sign In')]
    
    # Verificar se saiu da página de login
    Sleep    3s    # Aguardar processamento
    ${current_url}=    Get Location
    Should Not Contain    ${current_url}    login

User Can Logout Successfully
    [Tags]    ui    auth    logout    positive
    # Login primeiro
    Go To    ${BASE_URL}/login
    Wait Until Page Contains Element    css=form
    Input Text    css=input[type="email"]    ${TEST_EMAIL}
    Input Text    css=input[type="password"]    ${TEST_PASSWORD}
    Click Button    css=button[type="submit"]
    Wait Until Location Does Not Contain    login
    # Fazer logout
    Click Element    xpath=//button[contains(text(), 'Sair') or contains(text(), 'Logout')]
    Wait Until Page Contains Element    css=body
    # Deve voltar para página inicial sem estar logado
    Page Should Not Contain    ${TEST_NAME}