
*** Settings ***
Library    Browser

*** Variables ***
# Locators
${FIRST_NAME_INPUT}      [data-test="firstName"]
${LAST_NAME_INPUT}       [data-test="lastName"]
${POSTAL_CODE_INPUT}     [data-test="postalCode"]
${CONTINUE_BUTTON}       [data-test="continue"]
${FINISH_BUTTON}         [data-test="finish"]
${CHECKOUT_TITLE}        [data-test="title"]
${SUCCESS_MESSAGE}       [data-test="complete-header"]

*** Keywords ***
Verify Checkout Page Is Displayed
    Wait For Elements State    ${CHECKOUT_TITLE}    visible    timeout=10s
    Get Text    ${CHECKOUT_TITLE}    ==    Checkout: Your Information

Enter Checkout Information
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Fill Text    ${FIRST_NAME_INPUT}    ${first_name}
    Fill Text    ${LAST_NAME_INPUT}    ${last_name}
    Fill Text    ${POSTAL_CODE_INPUT}    ${postal_code}

Click Continue
    Click    ${CONTINUE_BUTTON}

Verify Checkout Overview Is Displayed
    Wait For Elements State    ${CHECKOUT_TITLE}    visible    timeout=10s
    Get Text    ${CHECKOUT_TITLE}    ==    Checkout: Overview

Click Finish
    Click    ${FINISH_BUTTON}

Verify Order Is Completed
    Wait For Elements State    ${SUCCESS_MESSAGE}    visible    timeout=10s
    Get Text    ${SUCCESS_MESSAGE}    ==    Thank you for your order!
