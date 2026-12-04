
*** Settings ***
Documentation    End-to-end checkout test scenarios.

Resource    ../../resources/pages/checkout/checkout_page.resource

Test Setup       Prepare Checkout Test
Test Teardown    Run Keywords
...              Run Keyword If Test Failed    Capture Failure Screenshot
...              AND    Close Browser Session

*** Test Cases ***

TC_001: Verify Checkout Information Page
    [Documentation]    Verify checkout information page is displayed.
    [Tags]    checkout    smoke    regression

    Verify Checkout Page Is Displayed


TC_002: Verify Checkout With Missing First Name
    [Documentation]    Verify validation when first name is missing.
    [Tags]    checkout    negative    regression

    Enter Checkout Information
    ...    ${EMPTY}
    ...    ${CHECKOUT_DATA}[last_name]
    ...    ${CHECKOUT_DATA}[postal_code]

    Click Continue

    Verify Checkout Error Message    First Name is required


TC_003: Verify Checkout With Missing Last Name
    [Documentation]    Verify validation when last name is missing.
    [Tags]    checkout    negative

    Enter Checkout Information
    ...    ${CHECKOUT_DATA}[first_name]
    ...    ${EMPTY}
    ...    ${CHECKOUT_DATA}[postal_code]

    Click Continue

    Verify Checkout Error Message    Last Name is required


TC_004: Verify Checkout With Missing Postal Code
    [Documentation]    Verify validation when postal code is missing.
    [Tags]    checkout    negative

    Enter Checkout Information
    ...    ${CHECKOUT_DATA}[first_name]
    ...    ${CHECKOUT_DATA}[last_name]
    ...    ${EMPTY}

    Click Continue

    Verify Checkout Error Message    Postal Code is required


TC_005: Verify Checkout Order Overview
    [Documentation]    Verify products and price summary on checkout overview.
    [Tags]    checkout    regression

    Enter Checkout Information
    ...    ${CHECKOUT_DATA}[first_name]
    ...    ${CHECKOUT_DATA}[last_name]
    ...    ${CHECKOUT_DATA}[postal_code]

    Click Continue

    Verify Checkout Overview Is Displayed
    Verify Checkout Contains Products
    Verify Checkout Item Count    1

    ${item_total}=    Get Item Total
    ${tax}=    Get Tax Amount
    ${total}=    Get Total Amount

    Should Not Be Empty    ${item_total}
    Should Not Be Empty    ${tax}
    Should Not Be Empty    ${total}


TC_006: Verify Successful Order Placement
    [Documentation]    Verify user can successfully place an order.
    [Tags]    checkout    smoke    regression

    Enter Checkout Information
    ...    ${CHECKOUT_DATA}[first_name]
    ...    ${CHECKOUT_DATA}[last_name]
    ...    ${CHECKOUT_DATA}[postal_code]

    Click Continue
    Verify Checkout Overview Is Displayed

    Click Finish

    Verify Order Is Completed


TC_007: Verify Cancel Checkout
    [Documentation]    Verify cancelling checkout returns user to inventory.
    [Tags]    checkout    regression

    Cancel Checkout

    Verify Inventory Page Is Displayed
