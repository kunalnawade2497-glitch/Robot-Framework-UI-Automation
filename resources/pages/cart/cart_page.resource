
*** Settings ***
Library      Browser
Library      cart_variables.py
Library      ../../../libraries/json_data.py

Variables    cart_variables.py

Resource     ../../common/browser_setup.resource
Resource     ../login/login_page.resource


*** Variables ***
${CHECKOUT_DATA}    value
${ALTERNATE_CHECKOUT_DATA}    value



*** Keywords ***
Verify Cart Page Is Displayed
    Wait For Elements State    ${CART_TITLE}    visible    timeout=10s
    Get Text    ${CART_TITLE}    ==    Your Cart

Verify Cart Contains Products
    ${count}=    Get Element Count    ${CART_ITEMS}
    Should Be True    ${count} > 0    Cart is empty

Verify Cart Product Details
    [Arguments]    ${product_name}    ${expected_quantity}
    ${locator}=    Get Cart Quantity Locator    ${product_name}
    ${actual_quantity}=    Get Text    ${locator}
    Should Be Equal As Integers   ${actual_quantity}    ${expected_quantity}

Get Cart Product Count
    ${count}=    Get Element Count    ${CART_ITEMS}
    RETURN    ${count}

Click Checkout
    Click    ${CHECKOUT_BUTTON}

Continue Shopping
    Click    ${CONTINUE_SHOPPING}

Verify Product Is In Cart
    [Arguments]    ${product_name}
    ${locator}=    Get Cart Product Locator    ${product_name}
    Wait For Elements State    ${locator}    visible    timeout=10s

Get Cart Product Price
    [Arguments]    ${product_name}
    ${locator}=    Get Cart Price Locator    ${product_name}
    ${price}=    Get Text    ${locator}
    RETURN    ${price}

Prepare Cart Test
    ${user}=    Get Test Data    users.json    valid_user
    ${checkout}=    Get Test Data    checkout.json    standard_checkout
    Start Browser
    Open Application
    Login With Credentials  ${user}[username]   ${user}[password]
    Verify Inventory Page Is Displayed
    Set Test Variable    ${CHECKOUT_DATA}    ${checkout}

Prepare Multiple Product Cart Test
    ${user}=    Get Test Data    users.json    valid_user
    ${checkout}=    Get Test Data    checkout.json    standard_checkout
    ${alternate}=    Get Test Data    checkout.json    alternate_checkout
    Start Browser
    Open Application
    Login With Credentials   ${user}[username]   ${user}[password]
    Verify Inventory Page Is Displayed
    Set Test Variable    ${CHECKOUT_DATA}    ${checkout}
    Set Test Variable    ${ALTERNATE_CHECKOUT_DATA}    ${alternate}

Remove First Product From Cart
    Wait For Elements State    ${REMOVE_BUTTON}    visible    timeout=10s
    Click    ${REMOVE_BUTTON}