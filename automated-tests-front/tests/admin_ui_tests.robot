*** Settings ***
Documentation    Admin UI Tests for Cinema Frontend Application
Library          SeleniumLibrary
Resource         ../resources/ui_keywords.resource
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