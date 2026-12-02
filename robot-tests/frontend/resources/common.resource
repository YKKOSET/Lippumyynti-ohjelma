*** Settings ***
Library    Browser


*** Variables ***
${BASE_URL}             http://localhost:5173/
${TARK_URL}             http://localhost:5173/tarkistus
${MYYN_URL}             http://localhost:5173/myynti
${MYYRAP_URL}           http://localhost:5173/ostohistoria
${TAPHAL_URL}           http://localhost:5173/lisaatapahtuma


${SIGN_IN}              role=button[name="Kirjaudu"s]
${LOGOUT}               role=button[name="Kirjaudu ulos"s]

${MENUICON}             css=button:has([data-testid="MenuIcon"])
${TAPBOX}               role=combobox[name="Tapahtuma"]
${ESIBOX}               role=combobox[name="Esityskerta"]
${MYYNTIKORTTI}          css=.MuiCard-root


*** Keywords ***
Kirjaudu Adminina
    Fill Secret                input[type="text"]                  $ADMIN_USER
    Fill Secret                input[type="password"]              $ADMIN_PASSWORD
    Click                      ${SIGN_IN}

Kirjaudu Userina
    Fill Secret                input[type="text"]                  $USER_USER
    Fill Secret                input[type="password"]              $USER_PASSWORD
    Click                      ${SIGN_IN}

Kirjaudu Myyjana
    Fill Secret                input[type="text"]                  $MYYJA_USER
    Fill Secret                input[type="password"]              $MYYJA_PASSWORD
    Click                      ${SIGN_IN}

Mene myyntisivulle (admin)
    Kirjaudu Adminina
    Wait For Elements State    text=Tapahtumat                     visible
    Click                      ${MENUICON}
    Click                      role=menuitem[name="Myynti"]
    Wait For Elements State    ${TAPBOX}                           visible

Valitse Tapahtuma
    [Arguments]                ${nimi}
    Click                      ${TAPBOX}
    Click                      role=option[name="${nimi}"]

Mene lipun tarkistukseen (admin)
    Kirjaudu Adminina
    Wait For Elements State    text=Tapahtumat                     visible
    Click                      ${MENUICON}
    Click                      role=menuitem[name="Tarkistus"]
    Wait For Elements State    role=textbox[name="Sarjanumero"]    visible

Mene myyntihistoriaan (admin)
    Kirjaudu Adminina
    Wait For Elements State    text=Tapahtumat                     visible
    Click                      ${MENUICON}
    Click                      role=menuitem[name="Myyntiraportti"]
    Wait For Elements State    text=Myyntihistoria                 visible

Mene myyntihistoriaan (user)
    Kirjaudu Userina
    Wait For Elements State    text=Tapahtumat                     visible
    Click                      ${MENUICON}
    Click                      role=menuitem[name="Myyntiraportti"]