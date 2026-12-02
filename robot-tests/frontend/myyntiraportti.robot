*** Settings ***
Library                 Browser
Resource                resources/common.resource
Variables               resources/secrets.py

Suite Setup             New Browser    chromium    headless=True
Test Setup              New Page       ${BASE_URL}
Test Teardown           Close Page
Suite Teardown          Close Browser


*** Test Cases ***
Myyntihistoria-välilehti aukeaa
    Mene myyntihistoriaan (admin)

Latausilmoitus poistuu kun myynnit on haettu
    [Documentation]                        "Haetaan myyntitapahtumia..." -teksti ei jää näkyviin.
    Mene myyntihistoriaan (admin)
    Wait For Elements State                text=Haetaan myyntitapahtumia...    detached    timeout=15s
    Get Element Count                      text=Haetaan myyntitapahtumia...    ==    0

Myynnit näytetään
    [Documentation]                        Latauksen jälkeen näkyy myyntejä tai ilmoitus ettei myyntejä löydy.
    Mene myyntihistoriaan (admin)
    Wait For Elements State                text=Haetaan myyntitapahtumia...    detached    timeout=15s
    ${myynnit}=    Get Element Count       ${MYYNTIKORTTI}
    IF        ${myynnit} > 0
        Get Text        body    contains    Myynti #
    ELSE
        Get Text        body    contains    Myyntitapahtumia ei löytynyt
    END

Myyntikortilla näkyy myynnin numero ja lipun sarjanumero
    Mene myyntihistoriaan (admin)
    Wait For Elements State                text=Haetaan myyntitapahtumia...    detached    timeout=15s
    Get Text                               ${MYYNTIKORTTI} >> nth=0    contains    Myynti #
    ${teksti}=    Get Text                 ${MYYNTIKORTTI} >> nth=0
    Should Match Regexp    ${teksti}       Sarjanumero:|Myynnille ei löytynyt myyntirivejä

#2.12.2026 klo 15:30 testit menevät läpi

    

    