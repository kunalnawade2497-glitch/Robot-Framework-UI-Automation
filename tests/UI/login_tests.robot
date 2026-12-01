
*** Settings ***
Resource    ../../resources/common/browser_setup.resource
Resource    ../../resources/pages/login_page.resource

Library    ../../libraries/json_data.py

*** Test Cases ***
Test Case 01: Test Login Scenarios
    [Documentation]    Execute login scenarios using JSON test data
    [Template]    Verify Login Scenario

    valid_user
    invalid_user
    locked_user


*** Keywords ***
Verify Login Scenario
    [Arguments]    ${user_type}

    ${user}=    Get User Data    ${user_type}

    Start Browser

    TRY
        Open Application

        Login With Credentials
        ...    ${user}[username]
        ...    ${user}[password]

        ${expected_result}=    Set Variable    ${user}[expected_result]
        ${expected_value}=    Set Variable    ${user}[expected_value]

        IF    $expected_result == 'success'
            ${current_url}=    Get Url
            Should Contain    ${current_url}    ${expected_value}

        ELSE IF    $expected_result == 'error'
            ${error_message}=    Get Text    [data-test="error"]
            Should Contain    ${error_message}    ${expected_value}

        ELSE
            Fail    Invalid expected result: ${expected_result}
        END

    FINALLY
        Close Browser Session
    END
