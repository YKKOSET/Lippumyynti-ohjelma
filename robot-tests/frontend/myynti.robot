*** Settings ***
Library                 Browser
Resource                resources/common.resource
Variables               resources/secrets.py

Suite Setup             New Browser    chromium    headless=True
Test Setup              New Page       ${BASE_URL}
Test Teardown           Close Page
Suite Teardown          Close Browser


*** Variables ***
${LISAA_OPISKELIJA}      role=button[name="Lisää: Opiskelija"] >> nth=0
${VAHENNA_OPISKELIJA}    role=button[name="Vähennä: Opiskelija"] >> nth=0


*** Test Cases ***
Myyntisivu aukeaa ja otsikko näkyy
    Mene myyntisivulle (admin)
    Wait For Elements State    text=Myy liput    visible    timeout=15s 

Tapahtuma-pudotusvalikko löytyy
    Mene myyntisivulle (admin)
    Wait For Elements State    ${TAPBOX}    visible    timeout=10s

Esityskerta-pudotusvalikko löytyy
    Mene myyntisivulle (admin)
    Wait For Elements State    ${ESIBOX}    visible    timeout=10s

Tapahtumat listautuvat pudotusvalikkoon
    Mene myyntisivulle (admin)
    Click                      ${TAPBOX}
    Wait For Elements State    role=option[name="Kaikki tapahtumat"]    visible
    Wait For Elements State    role=option[name="Keikkakeidas"]         visible
    Wait For Elements State    role=option[name="Ruislock 2026"]        visible

Myyntilista näkyy
    Mene myyntisivulle (admin)
    Wait For Elements State    text=Myyntilista    visible    timeout=10s

Poista valinnat painike näkyy ja tyhjentää tapahtumavalinnan
    Mene myyntisivulle (admin)
    Valitse Tapahtuma          Vantaan kirjamessut
    Click                      ${ESIBOX}
    Click                      role=option[name*="ti 12.12.2028 klo 13.00"]
    Get Text    ${TAPBOX}      contains    Vantaan kirjamessut
    Get Text    ${ESIBOX}      contains    ti 12.12.2028 klo 13.00
    Wait For Elements State    role=button[name="Poista valinnat"]    visible
    Click                      role=button[name="Poista valinnat"]
    Get Text    ${TAPBOX}      contains    Kaikki tapahtumat
    Get Text    ${ESIBOX}      contains    Kaikki esityskerrat

Teatteri Aave eläkeläislippu saatavilla
    Mene myyntisivulle (admin)
    Valitse Tapahtuma          Teatterin Aave
    Wait For Elements State    text=Eläkeläinen >> nth=0    visible    timeout=10s

Keikkakeitaan esityskerta löytyy pudotusvalikosta
    Mene myyntisivulle (admin)
    Valitse Tapahtuma          Keikkakeidas
    Click                      ${ESIBOX}
    Wait For Elements State    role=option[name*="su 1.10.2028 klo 10.00"]    visible    timeout=15s

Lippujen plus- ja miinuspainikkeet
    [Documentation]            Miinuspainike saatavilla vasta kun lippuja on ensin lisätty
    Mene myyntisivulle (admin)
    Valitse Tapahtuma          Teatterin Aave
    Wait For Elements State    ${VAHENNA_OPISKELIJA}    disabled
    Click                      ${LISAA_OPISKELIJA}
    Wait For Elements State    ${VAHENNA_OPISKELIJA}    enabled
    Click                      ${VAHENNA_OPISKELIJA}
    Wait For Elements State    ${VAHENNA_OPISKELIJA}    disabled

Teatterin Aave lippujen lisääminen ja poistaminen myyntilistalta
    Mene myyntisivulle (admin)
    Valitse Tapahtuma          Teatterin Aave
    Wait For Elements State    text=Opiskelija >> nth=0    visible    timeout=10s
    # Klikkaa opiskelijalipun plus-painiketta kahdesti
    Click                      ${LISAA_OPISKELIJA}
    Get Text                   role=status[name="Opiskelija, määrä"] >> nth=0    ==    1
    Click                      ${LISAA_OPISKELIJA}
    Get Text                   role=status[name="Opiskelija, määrä"] >> nth=0    ==    2
    # Klikkaa normaalihintaisen pluspainiketta
    Click                      role=button[name="Lisää: Normaalihintainen"] >> nth=0
    # Tarkistetaan, että liput siirtyivät myyntilistalle
    Wait For Elements State    text=Myyntilista (3 kpl)    visible    timeout=10s
    Get Text                   role=status[name="Normaalihintainen, määrä"] >> nth=0    ==    1
    # Suorita maksu -painikkeen tulee ilmestyä
    Wait For Elements State    role=button[name*="Suorita maksu"]    visible    timeout=10s
    # Poistetaan opiskelijaliput myyntilistalta
    Click                       css=div:has(> div > p:text-is("Teatterin Aave · Opiskelija")) >> role=button[name="Poista"]
    Wait For Elements State     text=Myyntilista (1 kpl)    visible    timeout=10s
    #Tyhjennetään myyntilista
    Click                       role=button[name="Tyhjennä lista"]
    Wait For Elements State     text=Myyntilista (0 kpl)    visible    timeout=10s
    # Tarkistetaan, ettei Suorita maksu -painike ole enää käytettävissä
    Get Attribute               role=button[name*="Suorita maksu"]    disabled


# Testit menivät läpi 2.12.2026 1:00