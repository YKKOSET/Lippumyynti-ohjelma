*** Settings ***
Library    Browser


*** Variables ***
${BASE_URL}    http://localhost:5173

${SIGN_IN}              role=button[name="Kirjaudu"s]
${LOGOUT}               role=button[name="Kirjaudu ulos"s]


*** Keywords ***
Odota etusivun latautumista
    Wait For Elements State        text=TicketGuru       visible    timeout=30s

Kirjaudu Adminina
    Fill Secret                input[type="text"]          $ADMIN_USER
    Fill Secret                input[type="password"]      $ADMIN_PASSWORD
    Click                      ${SIGN_IN}

Kirjaudu Userina
    Fill Secret                input[type="text"]          $USER_USER
    Fill Secret                input[type="password"]      $USER_PASSWORD
    Click                      ${SIGN_IN}

Kirjaudu Myyjana
    Fill Secret                input[type="text"]          $MYYJA_USER
    Fill Secret                input[type="password"]      $MYYJA_PASSWORD
    Click                      ${SIGN_IN}

