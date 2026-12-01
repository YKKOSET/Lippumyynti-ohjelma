*** Settings ***
Library                 Browser
Resource                resources/common.resource
Variables               resources/secrets.py

Suite Setup             New Browser    chromium    headless=True
Test Setup              New Page       ${BASE_URL}
Test Teardown           Close Page
Suite Teardown          Close Browser


*** Test Cases ***

Menu-valikko aukeaa ja menee kiinni klikattaessa uudelleen
    Kirjaudu Adminina
    Wait For Elements State           role=menuitem[name="Myyntiraportti"]    hidden
    Click                             ${MENUICON}
    Wait For Elements State           role=menuitem[name="Myyntiraportti"]    visible
    Click With Options                ${MENUICON}    force=True
    Wait For Elements State           role=menuitem[name="Myyntiraportti"]    hidden

Menu-valikko aukeaa, ja menee kiinni klikattaessa muualle
    Kirjaudu Adminina
    Wait For Elements State           role=menuitem[name="Lisää tapahtuma"]    hidden
    Click                             ${MENUICON}
    Wait For Elements State           role=menuitem[name="Lisää tapahtuma"]    visible
    Click With Options                text=Näytä lisää >> nth=1    force=True
    Wait For Elements State           role=menuitem[name="Lisää tapahtuma"]    hidden
    
Kirjaudu ulos -ikonin vihje näkyy
    Kirjaudu Adminina
    Hover                             ${LOGOUT}
    Get Attribute                     css=button:has([data-testid="LockIcon"])    title    ==    Kirjaudu ulos
    
Tapahtumien otsikko ja tapahtumakortit näkyvät
    Kirjaudu Adminina
    Wait For Elements State           text=Tapahtumat    visible
    ${maara}=    Get Element Count    text=Näytä lisää
    Should Be True    ${maara} > 0

Hakukenttä löytyy
    Kirjaudu Adminina
    Wait For Elements State           role=textbox[name="Hae tapahtumaa nimellä"]    visible

Tuntemattoman tapahtuman haku näyttää ilmoituksen
    Kirjaudu Adminina
    Fill Text                         role=textbox[name="Hae tapahtumaa nimellä"]    tuntematontapahtumatralalaa
    Wait For Elements State           text=Ei tapahtumia.    visible

Tapahtuman hakeminen näyttää oikean tuloksen
    Kirjaudu Adminina
    Click                             role=textbox[name*="Hae tapahtumaa nimellä"i]
    Fill Text                         role=textbox[name*="Hae tapahtumaa nimellä"i]    aave
    Wait For Elements State           text=Teatterin aave    visible    timeout=10s
    ${maara}=    Get Element Count    text=Teatterin aave
    Should Be Equal As Integers       ${maara}    1

Kahden tapahtuman haku
    Kirjaudu Adminina
    Click                             role=textbox[name*="Hae tapahtumaa nimellä"i]
    Fill Text                         role=textbox[name*="Hae tapahtumaa nimellä"i]    aa
    Wait For Elements State           text=Teatterin aave    visible    timeout=10s
    Wait For Elements State           text=Vantaan kirjamessut    visible    timeout=10s
    ${aave}=    Get Element Count     text=Teatterin aave
    ${messut}=    Get Element Count   text=Vantaan kirjamessut
    Should Be Equal As Integers       ${aave}      1
    Should Be Equal As Integers       ${messut}    1

Siirtyminen lipun tarkastukseen onnistuu
    Kirjaudu Adminina
    Click                             ${MENUICON}
    Click                             role=menuitem[name="Tarkistus"]
    Get Url                           contains    ${BASE_URL}/tarkistus 

Tapahtuman haku, myy lippu, siirry myyntisivulle tapahtuma mukana
    Kirjaudu Adminina
    Click                             role=textbox[name*="Hae tapahtumaa nimellä"i]
    Fill Text                         role=textbox[name*="Hae tapahtumaa nimellä"i]    aave
    Click                             text=Näytä lisää
    Click                             button.MuiButton-contained:has-text("Myy lippuja")
    # Tarkistetaan siirtyminen myynti-sivulle
    Get Url                           contains    ${BASE_URL}/myynti
    # Tarkistetaan myyntisivun otsikko
    Wait For Elements State           text=Myy liput    visible    timeout=10s
    # Odotetaan, että tapahtuman pudotusvalikko ilmestyy
    Wait For Elements State           role=combobox[name="Tapahtuma"]    visible    timeout=10s
    # Odotetaan, että React päivittää pudotusvalikkoon oikean tapahtuman
    Get Text                          role=combobox[name="Tapahtuma"]    contains    Teatterin Aave    timeout=10s

# 1.12.2026 22:250 nämä testit menevät läpi
