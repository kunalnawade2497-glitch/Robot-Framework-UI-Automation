
*** Settings ***
Library    BuiltIn

*** Keywords ***

Log Test Started
    [Arguments]    ${test_name}
    Log    ===== TEST STARTED: ${test_name} =====    INFO

Log Test Step
    [Arguments]    ${message}
    Log    STEP: ${message}    INFO

Log Test Passed
    [Arguments]    ${test_name}
    Log    ===== TEST PASSED: ${test_name} =====    INFO

Log Test Failed
    [Arguments]    ${test_name}    ${error_message}
    Log    ===== TEST FAILED: ${test_name} =====    ERROR
    Log    Failure Reason: ${error_message}    ERROR

Log Browser Activity
    [Arguments]    ${message}
    Log    BROWSER: ${message}    INFO
