
*** Settings ***
Library    Browser

Resource    ../../resources/common/browser_setup.resource
Resource    ../../resources/common/assertions.resource
Resource    ../../resources/pages/inventory_page.resource

Library    ../../libraries/json_data.py

*** Variables ***
${USERNAME_FIELD}    id=user-name
${PASSWORD_FIELD}    id=password
${LOGIN_BUTTON}      id=login-button

*** Keywords ***
Enter Username
    [Arguments]    ${username}
    Fill Text    ${USERNAME_FIELD}    ${username}

Enter Password
    [Arguments]    ${password}
    Fill Text    ${PASSWORD_FIELD}    ${password}

Click Login Button
    Click    ${LOGIN_BUTTON}

Login With Credentials
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login Button

Loging In To Application
    [Arguments]     ${user_name}   ${password}
    Open Application
    Login With Credentials    ${user_name}    ${password}
    Verify Inventory Page Is Displayed

*** Keywords ***
Verify Login Scenario
    [Arguments]    ${user_type}

    ${user}=    Get User Data    ${user_type}

    Start Browser

    TRY
        Open Application

        Log    Executing login for ${user_type}

        Login With Credentials
        ...    ${user}[username]
        ...    ${user}[password]

        ${expected_result}=    Set Variable    ${user}[expected_result]
        ${expected_value}=    Set Variable    ${user}[expected_value]

        IF    $expected_result == 'success'
            Verify Current URL Contains    ${expected_value}

        ELSE IF    $expected_result == 'error'
           Verify Text Is Present   [data-test="error"]    ${expected_value}

        ELSE
            Fail    Invalid expected result: ${expected_result}
        END

    EXCEPT    AS    ${error}
        Capture Failure Screenshot
        Fail    ${error}

    FINALLY
        Close Browser Session
    END
