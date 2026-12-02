*** Settings ***
Library                 Browser
Resource                resources/common.resource
Variables               resources/secrets.py

Suite Setup             New Browser    chromium    headless=True
Test Setup              New Page       ${BASE_URL}
Test Teardown           Close Page
Suite Teardown          Close Browser


*** Test Cases ***
Open Login Page
    [Documentation]            Testataan, että sivusto aukeaa
    Get Title            ==    Ticketguru

Admin kirjautuu
    Kirjaudu                   ${ADMIN_USER}        ${ADMIN_PASSWORD}   
    Wait For Elements State    text=Tapahtumat      visible

User kirjautuu
    Kirjaudu                   ${USER_USER}         ${USER_PASSWORD}
    Wait For Elements State    text=Tapahtumat      visible

Myyjä kirjautuu
    Kirjaudu                   ${MYYJA_USER}        ${MYYJA_PASSWORD}
    Wait For Elements State    text=Tapahtumat      visible

Admin kirjautuu ja kirjautuu ulos
    Kirjaudu                   ${ADMIN_USER}        ${ADMIN_PASSWORD}   
    Wait For Elements State    text=Tapahtumat      visible
    Click                      ${LOGOUT} 
    Wait For Elements State    ${SIGN_IN}           visible

Virheellinen salasana
    Fill Secret                input[type="text"]      $ADMIN_USER
    Fill Text                  input[type="password"]  vaarasalasana
    Click                      ${SIGN_IN}
    Wait For Elements State    text=Virheellinen käyttäjätunnus tai salasana     visible

Tuntematon käyttäjätunnus
    Fill Text                  input[type="text"]      eivoi@olla.fi
    Fill Text                  input[type="password"]  jotain465#ggH
    Click                      ${SIGN_IN}
    Wait For Elements State    text=Virheellinen käyttäjätunnus tai salasana     visible

Salasana puuttuu
    Fill Secret                input[type="text"]        $ADMIN_USER
    Click                      ${SIGN_IN}
    Get Property               input[type="password"]    validationMessage    !=    ${EMPTY}

#1.12.2026 klo 11:15 nämä testit menevät läpi

*** Keywords ***
Kirjaudu
    [Arguments]                ${USERNAME}    ${PASSWORD}
    Fill Secret                input[type="text"]          ${USERNAME}
    Fill Secret                input[type="password"]      ${PASSWORD}
    Click                      ${SIGN_IN}
