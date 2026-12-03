*** Settings ***
Library                 Browser
Library                 RequestsLibrary
Resource                resources/common.resource
Variables               resources/secrets.py

Suite Setup             New Browser    chromium    headless=True
Test Setup              New Page       ${BASE_URL}
Test Teardown           Close Page
Suite Teardown          Close Browser


*** Variables ***
${SARJANUMERO}          00220000-0000-3230-0070-000000000003
${SARJANUMERO2}         00220000-0000-3230-0070-000000000004
${SARJANUMERO2API}      http://localhost:8080/api/liput/00220000-0000-3230-0070-000000000004

${API}                  http://localhost:8080
${SIGN_IN_API}          role=button[name="Sign in"s]


*** Test Cases ***
Tarkistussivu aukeaa ja sarjanumeron hakukenttä löytyy
    Mene lipun tarkistukseen (admin)

Lipun haku onnistuu
    Mene lipun tarkistukseen (admin)
    Hae lippu                          ${SARJANUMERO}
    Wait For Elements State            text=Lippu löytyi!    visible    timeout=30s

Lipussa näkyy qr-koodi
    Mene lipun tarkistukseen (admin)
    Hae lippu                          ${SARJANUMERO}
    Wait For Elements State            role=img[name="Lipun QR-koodi"]    visible    timeout=30s
    
Lipun haku väärin muotoilulla sarjanumerolla ei onnistu
    Mene lipun tarkistukseen (admin)
    Hae lippu                          a12frg65zds65fxg1c6xv586095dfgaedr465ujhyt
    Wait For Elements State            text=Haku epäonnistui    visible    timeout=30s

Lipun haku väärällä sarjanumerolla ei onnistu
    Mene lipun tarkistukseen (admin)
    Hae lippu                          00220000-0000-3230-1170-000000000088
    Wait For Elements State            text=Lippua ei löytynyt    visible    timeout=30s

Lipputyyppi lukee lipussa
    Mene lipun tarkistukseen (admin)
    Hae lippu                          ${SARJANUMERO}
    Wait For Elements State            text=Normaalihintainen    visible    timeout=30s

Lipun tilavalinnan painike löytyy
    Mene lipun tarkistukseen (admin)
    Hae lippu                          ${SARJANUMERO}
    Wait For Elements State            role=switch    visible    timeout=30s

Lipun tilan vaihtaminen ja palauttaminen
    Mene lipun tarkistukseen (admin)
    Hae lippu                          ${SARJANUMERO}
    # Odotetaan, että kytkin löytyy
    Wait For Elements State            role=switch    visible    timeout=30s
    # Varmistetaan alkuperäinen tila: käyttämätön
    Get Checkbox State                 role=switch    ==    unchecked
    # Vaihdetaan tila: käytetty
    Click                              role=switch
    # Odotetaan tallennuksen onnistuvan
    Wait For Elements State            text=Tiedot tallennettu    visible    timeout=20s
    # Tarkistetaan tilan muutos
    Get Checkbox State                 role=switch    ==    checked
    # Palautetaan käyttämättömäksi
    Click                              role=switch
    # Odotetaan tallennuksen onnistuvan
    Wait For Elements State            text=Tiedot tallennettu    visible    timeout=20s
    # Tarkistetaan tila: käyttämätön
    Get Checkbox State                 role=switch    ==    unchecked

Lipun tila vaihtuu backendissa
    Mene lipun tarkistukseen (admin)
    Hae lippu                          ${SARJANUMERO2}
    Wait For Elements State            role=switch    visible    timeout=30s
    # Alkutila: käyttämätön (UI ja API)
    Get Checkbox State                 role=switch    ==    unchecked
    Lipun tila backendissä             false
    # Vaihdetaan käytetyksi, tilan tarkistus API
    Click                              role=switch
    Wait For Elements State            text=Tiedot tallennettu    visible    timeout=20s
    Wait Until Keyword Succeeds        10s    500ms    Lipun tila backendissä    true
    # Palautetaan käyttämättömäksi
    Click                              role=switch
    Wait For Elements State            text=Tiedot tallennettu    visible    timeout=20s
    # Tarkistetaan tila UI ja API
    Get Checkbox State                 role=switch    ==    unchecked
    Wait Until Keyword Succeeds        10s    500ms    Lipun tila backendissä    false


*** Keywords ***
Hae lippu
    [Arguments]                        ${lippu}
    Fill Text                          role=textbox[name="Sarjanumero"]    ${lippu}

Lipun tila backendissä
    [Arguments]                        ${odotettu}
    New Page                           ${SARJANUMERO2API}
    ${teksti}=             Get Text    body
    Close Page
    Should Match Regexp                ${teksti}    "kaytetty"\\s*:\\s*${odotettu}