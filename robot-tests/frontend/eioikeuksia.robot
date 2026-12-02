*** Settings ***
Library                 Browser
Resource                resources/common.resource
Variables               resources/secrets.py

Suite Setup             New Browser    chromium    headless=True
Test Setup              New Page       ${BASE_URL}
Test Teardown           Close Page
Suite Teardown          Close Browser


*** Test Cases ***
USER ei nää myyntihistoria-sivua
    [Documentation]                    Ilman oikeuksia käyttäjä näkee Ei käyttöoikeuksia -virhesivun.
    Mene myyntihistoriaan (user)
    Wait For Elements State            text=Ei käyttöoikeuksia    visible    timeout=10s
    Wait For Elements State            text=Sinulla ei ole oikeuksia tämän sivun tai toiminnon käyttämiseen.
    Get Element Count                  ${MYYNTIKORTTI}    ==    0

Ei käyttöoikeuksia-ilmoituksesta pääsee painikkeella takaisin etusivulle
    Mene myyntihistoriaan (user)
    Wait For Elements State            text=Ei käyttöoikeuksia    visible    timeout=10s
    Click                              role=button[name=/TAKAISIN ETUSIVULLE/i]
    Get Url                ==          ${BASE_URL}
    Wait For Elements State            text=Tapahtumat    visible

#2.12.2026 klo 15:40 testit menevät läpi