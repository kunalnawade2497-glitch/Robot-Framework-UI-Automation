
*** Settings ***
Resource    ../../resources/common/browser_setup.resource
Resource    ../../resources/pages/login/login_page.resource


*** Test Cases ***
TC_001: Test Login Scenarios
    [Documentation]    Execute login scenarios using JSON test data
    [Tags]    login    regression
    [Template]    Verify Login Scenario

    valid_user
    invalid_user
    locked_user