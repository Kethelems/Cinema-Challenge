*** Variables ***
Documentation    Variáveis base para testes de UI

# Base URLs
${BASE_URL}             http://localhost:5000
${BROWSER}              chrome
${TIMEOUT}              10s
${IMPLICIT_WAIT}        5s

# Seletores comuns
${LOGIN_FORM}           css=form
${EMAIL_INPUT}          css=input[type="email"]
${PASSWORD_INPUT}       css=input[type="password"]
${SUBMIT_BUTTON}        css=button[type="submit"]
