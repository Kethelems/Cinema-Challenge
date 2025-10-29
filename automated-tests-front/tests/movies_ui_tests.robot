*** Settings ***
Documentation    Movies UI Tests for Cinema Frontend Application
Library          SeleniumLibrary
Resource         ../resources/ui_keywords.resource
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