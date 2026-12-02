*** Settings ***
Library                 Browser
Resource                resources/common.resource
Variables               resources/secrets.py

Suite Setup             New Browser    chromium    headless=True
Test Setup              New Page       ${BASE_URL}
Test Teardown           Close Page
Suite Teardown          Close Browser

*** Variables ***
${SARJANUMERO}          00220000-0000-3230-0070-000000000003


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
    # Vaihdetaan lippu käytetyksi
    Click                              role=switch
    # Odotetaan ilmoituksen kertovan tallennuksen onnistuneen
    Wait For Elements State            text=Tiedot tallennettu    visible    timeout=20s
    # Odotetaan tilan muuttuvan
    Get Checkbox State                 role=switch    ==    checked
    # Vaihdetaan takaisin käyttämättömäksi
    Click                              role=switch
    # Odotetaan ilmoituksen kertovan tallennuksen onnistuneen
    Wait For Elements State            text=Tiedot tallennettu    visible    timeout=20s
    # Tarkistetaan palautunut tila
    Get Checkbox State                 role=switch    ==    unchecked
    # Tarkistetaan, että kytkin on pois päältä

# 2.12.2026 2:00 testit menevät läpi

*** Keywords ***
Hae lippu
    [Arguments]                        ${lippu}
    Fill Text                          role=textbox[name="Sarjanumero"]    ${lippu}