*** Settings ***
Documentation    Admin UI Tests for Cinema Frontend Application
Library          SeleniumLibrary
Resource         ../resources/keywords/ui_keywords.resource
Resource         ../resources/variables/base.resource
Resource         ../resources/variables/variables.resource
Test Setup       Open Cinema App
Test Teardown    Close Browser

*** Test Cases ***
Admin Can Access Admin Panel
    [Documentation]    Verifica se admin consegue acessar painel administrativo
    [Tags]             ui    admin    authentication    positive
    # Login como admin
    Login As Admin
    # Acessar painel admin
    Go To              ${BASE_URL}/admin
    Wait Until Page Contains Element    css=body    timeout=10s
    # Deve mostrar painel administrativo
    Page Should Not Contain    403
    Page Should Not Contain    Não autorizado

Admin Can Manage Movies
    [Documentation]    Verifica se admin consegue gerenciar filmes
    [Tags]             ui    admin    movies    management
    # Login como admin
    Login As Admin
    # Ir para gestão de filmes
    Go To              ${BASE_URL}/admin/movies
    Wait Until Page Contains Element    css=body    timeout=10s
    # Deve mostrar interface de gestão de filmes
    Page Should Not Contain    404
    Page Should Not Contain    403
*** Settings ***
Documentation    Authentication UI Tests for Cinema Frontend Application
Library          SeleniumLibrary
Resource         ../resources/keywords/ui_keywords.resource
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
*** Settings ***
Documentation    Movies UI Tests for Cinema Frontend Application
Library          SeleniumLibrary
Resource         ../resources/keywords/ui_keywords.resource
Resource         ../resources/variables/base.resource
Resource         ../resources/variables/variables.resource
Test Setup       Open Cinema App
Test Teardown    Close Browser

*** Test Cases ***
User Can Browse Movies
    [Documentation]    Verifica se usuário consegue navegar pela lista de filmes
    [Tags]             ui    movies    browsing    positive
    Go To              ${BASE_URL}
    Wait Until Page Contains Element    css=body    timeout=10s
    # Navegar para página de filmes
    Wait Until Element Is Visible    xpath=//a[contains(@href, '/movies') or contains(text(), 'Filmes')]    timeout=5s
    Click Element      xpath=//a[contains(@href, '/movies') or contains(text(), 'Filmes')]
    Wait Until Page Contains Element    css=body    timeout=10s
    # Deve mostrar lista de filmes
    Page Should Not Contain    404
    Page Should Not Contain    Erro

User Can View Movie Details
    [Documentation]    Verifica se usuário consegue visualizar detalhes de um filme
    [Tags]             ui    movies    details    positive
    Go To              ${BASE_URL}
    Wait Until Page Contains Element    css=body    timeout=10s
    # Clicar no primeiro filme disponível
    ${movie_elements}=    Get WebElements    xpath=//a[contains(@href, '/movies/')]
    ${has_movies}=        Get Length    ${movie_elements}
    Run Keyword If        ${has_movies} > 0    Click Element    ${movie_elements}[0]
    Wait Until Page Contains Element    css=body    timeout=10s
    # Deve mostrar detalhes do filme
    Page Should Not Contain    404
*** Settings ***
Documentation    Profile UI Tests for Cinema Frontend Application
Library          SeleniumLibrary
Resource         ../resources/keywords/ui_keywords.resource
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
*** Settings ***
Documentation    Security UI Tests for Cinema Frontend Application
Library          SeleniumLibrary
Resource         ../resources/keywords/ui_keywords.resource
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

