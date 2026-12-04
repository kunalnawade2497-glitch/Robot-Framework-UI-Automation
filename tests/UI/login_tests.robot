
*** Settings ***
Resource    ../../resources/common/browser_setup.resource
Resource    ../../resources/pages/login/login_page.resource

Test Setup       Start Browser
Test Teardown    Close Test Browser


*** Test Cases ***
TC_001: Verify Login With Valid User
    [Documentation]    Verify login with valid credentials
    [Tags]    login    smoke    regression
    Verify Login Scenario    valid_user


TC_002: Verify Login With Invalid User
    [Documentation]    Verify login with invalid credentials
    [Tags]    login    regression
    Verify Login Scenario    invalid_user


TC_003: Verify Login With Locked User
    [Documentation]    Verify login with locked user credentials
    [Tags]    login    regression
    Verify Login Scenario    locked_user
