
*** Settings ***
Library     Browser
Library     OperatingSystem
Resource    ../variables/config.resource


*** Variables ***
${BASE_URL}    value



*** Keywords ***

Configure Environment
    IF    '${ENV}' == 'qa'
        Set Suite Variable    ${BASE_URL}    ${QA_URL}
    ELSE IF    '${ENV}' == 'staging'
        Set Suite Variable    ${BASE_URL}    ${STAGING_URL}
    ELSE
        Fail    Invalid environment: ${ENV}
    END

Start Browser
    Configure Environment
    Log    Starting browser: ${BROWSER}
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context

Open Application
    Log    Opening application: ${BASE_URL}
    New Page    ${BASE_URL}

Capture Failure Screenshot
    ${screenshot_dir}=    Set Variable    ${OUTPUT DIR}${/}screenshots
    Create Directory    ${screenshot_dir}

    ${screenshot_path}=    Set Variable
    ...    ${screenshot_dir}${/}${TEST NAME}.png

    Log    Capturing failure screenshot
    Run Keyword And Ignore Error
    ...    Take Screenshot
    ...    filename=${screenshot_path}

Close Browser Session
    Log    Closing browser session
    Close Browser
