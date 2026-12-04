
*** Settings ***
Library    Browser
Library    ../../../libraries/json_data.py

Variables    checkout_variables.py

Resource    ../../common/browser_setup.resource
Resource    ../login/login_page.resource
Resource    ../inventory/inventory_page.resource
Resource    ../cart/cart_page.resource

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

Verify Checkout Error Message
    [Arguments]    ${expected_message}
    Wait For Elements State    ${ERROR_MESSAGE}    visible    timeout=10s
    ${actual_message}=    Get Text    ${ERROR_MESSAGE}
    Should Contain    ${actual_message}    ${expected_message}

Verify Checkout Overview Is Displayed
    Wait For Elements State    ${CHECKOUT_TITLE}    visible    timeout=10s
    Get Text    ${CHECKOUT_TITLE}    ==    Checkout: Overview

Verify Checkout Contains Products
    ${count}=    Get Element Count    ${OVERVIEW_ITEMS}
    Should Be True    ${count} > 0    No products found in checkout overview

Click Finish
    Click    ${FINISH_BUTTON}

Verify Order Is Completed
    Wait For Elements State    ${SUCCESS_MESSAGE}    visible    timeout=10s
    Get Text    ${SUCCESS_MESSAGE}    ==    Thank you for your order!

Verify Checkout Item Count
    [Arguments]    ${expected_count}
    ${actual_count}=    Get Element Count    ${OVERVIEW_ITEMS}
    Should Be Equal As Integers    ${actual_count}    ${expected_count}

Get Item Total
    ${amount}=    Get Text    ${ITEM_TOTAL}
    RETURN    ${amount}

Get Tax Amount
    ${amount}=    Get Text    ${TAX_AMOUNT}
    RETURN    ${amount}

Get Total Amount
    ${amount}=    Get Text    ${TOTAL_AMOUNT}
    RETURN    ${amount}

Cancel Checkout
    Click    ${CANCEL_BUTTON}

Prepare Checkout Test
    ${user}=    Get Test Data    users.json    valid_user
    ${checkout}=    Get Test Data    checkout.json    standard_checkout
    Set Test Variable    ${CHECKOUT_DATA}    ${checkout}
    Start Browser
    Open Application
    Login With Credentials
    ...    ${user}[username]
    ...    ${user}[password]
    Verify Inventory Page Is Displayed
    Add Product To Cart    ${CHECKOUT_DATA}[product_name]
    Open Shopping Cart
    Verify Cart Page Is Displayed
    Click Checkout
    Verify Checkout Page Is Displayed

Prepare Checkout Overview Test
    Prepare Checkout Test
    Enter Checkout Information
    ...    ${CHECKOUT_DATA}[first_name]
    ...    ${CHECKOUT_DATA}[last_name]
    ...    ${CHECKOUT_DATA}[postal_code]
    Click Continue
    Verify Checkout Overview Is Displayed