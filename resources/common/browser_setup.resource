
*** Settings ***
Library    Browser

*** Variables ***
${BASE_URL}       https://www.saucedemo.com/
${BROWSER}        chromium
${HEADLESS}       ${False}

*** Keywords ***
Start Browser
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context

Open Application
    New Page    ${BASE_URL}

Close Browser Session
    Close Browser
