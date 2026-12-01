
*** Settings ***
Resource    ../../resources/common/browser_setup.resource
Resource    ../../resources/pages/login_page.resource


*** Test Cases ***
Test Case 01: Test Login Scenarios
    [Documentation]    Execute login scenarios using JSON test data
    [Template]    Verify Login Scenario

    valid_user
    invalid_user
    locked_user