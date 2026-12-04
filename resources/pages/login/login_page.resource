
*** Settings ***
Resource    ../../../resources/common/browser_setup.resource
Resource    ../../../resources/common/assertions.resource
Resource    ../../../resources/pages/inventory/inventory_page.resource

Library     ../../../libraries/json_data.py

Variables   login_variables.py


*** Keywords ***
Enter Username
    [Arguments]    ${username}
    Fill Text    ${USERNAME_INPUT}    ${username}


Enter Password
    [Arguments]    ${password}
    Fill Text    ${PASSWORD_INPUT}    ${password}


Click Login Button
    Click    ${LOGIN_BUTTON}


Login With Credentials
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login Button


Login To Application
    [Arguments]    ${user_name}    ${password}
    Open Application
    Login With Credentials    ${user_name}    ${password}
    Verify Inventory Page Is Displayed


Verify Login Scenario
    [Arguments]    ${user_type}

    ${user}=    Get Test Data    users.json    ${user_type}

    Open Application

    Log    Executing login for ${user_type}

    Login With Credentials
    ...    ${user}[username]
    ...    ${user}[password]

    IF    $user['expected_result'] == 'success'
        Verify Current URL Contains    ${user}[expected_value]

    ELSE IF    $user['expected_result'] == 'error'
        Verify Text Is Present
        ...    //h3[@data-test='error']
        ...    ${user}[expected_value]

    ELSE
        Fail    Invalid expected result: ${user}[expected_result]
    END