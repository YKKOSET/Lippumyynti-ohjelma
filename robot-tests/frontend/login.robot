*** Settings ***
Library                 Browser
Variables               resources/secrets.py

Suite Setup             New Browser    chromium    headless=True
Suite Teardown          Close Browser


*** Variables ***
${BASE_URL}             http://localhost:5173/
${USERNAME}      
${PASSWORD} 

${SIGN_IN}              role=button[name="Kirjaudu"s]
${LOGOUT}               role=button[name="Kirjaudu ulos"s]



*** Test Cases ***
Open Login Page
    [Documentation]            Testataan, että sivusto aukeaa
    New Page                   ${BASE_URL}

    Get Title            ==    Ticketguru

Admin kirjautuu
    Kirjaudu                   $ADMIN_USER        $ADMIN_PASSWORD   
    Wait For Elements State    text=Tapahtumat    visible

User kirjautuu
    Kirjaudu                   $USER_USER         $USER_PASSWORD
    Wait For Elements State    text=Tapahtumat    visible

Myyjä kirjautuu
    Kirjaudu                   $MYYJA_USER        $MYYJA_PASSWORD
    Wait For Elements State    text=Tapahtumat    visible

Admin kirjautuu ja kirjautuu ulos
    Kirjaudu                   $ADMIN_USER        $ADMIN_PASSWORD   
    Wait For Elements State    text=Tapahtumat    visible
    Click                      ${LOGOUT} 
    Get Title            ==    Ticketguru

Virheellinen salasana
    New Page                    ${BASE_URL}
    Fill Secret                input[type="text"]      $ADMIN_USER
    Fill Text                  input[type="password"]  vaarasalasana
    Click                      ${SIGN_IN}
    Wait For Elements State    text=Virheellinen käyttäjätunnus tai salasana     visible

Tuntematon käyttäjätunnus
    New Page                   ${BASE_URL}
    Fill Text                  input[type="text"]      eivoi@olla.fi
    Fill Text                  input[type="password"]  jotain465#ggH
    Click                      ${SIGN_IN}
    Wait For Elements State    text=Virheellinen käyttäjätunnus tai salasana     visible

Salasana puuttuu
    New Page                   ${BASE_URL}
    Fill Secret                input[type="text"]      $ADMIN_USER
    Get Property               input[type="password"]    validationMessage


#30.11.2026 nämä testit menevät läpi

*** Keywords ***
Kirjaudu
    [Arguments]                ${USERNAME}    ${PASSWORD}
    New Page                   ${BASE_URL}
    Fill Secret                input[type="text"]          ${USERNAME}
    Fill Secret                input[type="password"]      ${PASSWORD}
    Click                      ${SIGN_IN}
