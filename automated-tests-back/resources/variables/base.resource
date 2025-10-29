*** Settings ***
Documentation    Variáveis das URLs

Library    RequestsLibrary
Library    Browser
Library    SeleniumLibrary
Library    DateTime
Library    FakerLibrary
Library    Collections
Library    String

*** Variables ***
# URLs
${BASE_API_URL}       http://localhost:5000/api/v1
${BASE_WEB_URL}       http://localhost:5000/

# Browser Configuration
${BROWSER}          chromium
${HEADLESS}         ${True}

# Diretories
${SCREENSHOT_DIR}   ${EXECDIR}/screenshots

# Test Data Files
${TEST_DATA_DIR}    ${EXECDIR}/test_data

*** Keywords ***
Start Session  
    Create Session    api    ${BASE_API_URL}
