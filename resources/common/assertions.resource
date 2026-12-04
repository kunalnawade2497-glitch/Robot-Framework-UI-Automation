
*** Settings ***
Library    Browser
Library    BuiltIn

*** Keywords ***

# URL Assertions

Verify Current URL Contains
    [Arguments]    ${expected_url}
    ${actual_url}=    Get Url
    Should Contain    ${actual_url}    ${expected_url}
    Log    URL validation passed: ${actual_url}


Verify Current URL Equals
    [Arguments]    ${expected_url}
    ${actual_url}=    Get Url
    Should Be Equal    ${actual_url}    ${expected_url}
    Log    URL validation passed

# Element Assertions
Verify Element Is Visible
    [Arguments]    ${locator}
    Wait For Elements State  ${locator}    visible    timeout=10s
    Log    Element is visible: ${locator}

Verify Element Is Hidden
    [Arguments]    ${locator}
    Wait For Elements State   ${locator}    hidden    timeout=10s
    Log    Element is hidden: ${locator}

Verify Element Is Enabled
    [Arguments]    ${locator}
    Get Element States    ${locator}    contains    enabled
    Log    Element is enabled: ${locator}

Verify Element Is Disabled
    [Arguments]    ${locator}
    Get Element States    ${locator}    contains    disabled
    Log    Element is disabled: ${locator}

# Text Assertions
Verify Text Is Present
    [Arguments]    ${locator}    ${expected_text}
    ${actual_text}=    Get Text    ${locator}
    Should Contain    ${actual_text}    ${expected_text}
    Log    Text validation passed: ${expected_text}

Verify Text Equals
    [Arguments]    ${locator}    ${expected_text}
    ${actual_text}=    Get Text    ${locator}
    Should Be Equal    ${actual_text}    ${expected_text}
    Log    Exact text validation passed

# Value Assertions
Verify Element Count
    [Arguments]    ${locator}    ${expected_count}
    Get Element Count    ${locator}    ==    ${expected_count}
    Log    Element count validation passed

Verify Input Value
    [Arguments]    ${locator}    ${expected_value}
    ${actual_value}=    Get Property    ${locator}    value
    Should Be Equal    ${actual_value}    ${expected_value}
    Log    Input value validation passed
