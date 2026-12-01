*** Settings ***
Library    Browser

*** Variables ***
${CART_TITLE}          [data-test="title"]
${CART_ITEMS}          [data-test="inventory-item"]
${CHECKOUT_BUTTON}     [data-test="checkout"]
${CONTINUE_SHOPPING}   [data-test="continue-shopping"]

*** Keywords ***
Verify Cart Page Is Displayed
    Wait For Elements State    ${CART_TITLE}    visible    timeout=10s
    Get Text    ${CART_TITLE}    ==    Your Cart

Verify Cart Contains Products
    ${count}=    Get Element Count    ${CART_ITEMS}
    Should Be True    ${count} > 0    Cart is empty

Get Cart Product Count
    ${count}=    Get Element Count    ${CART_ITEMS}
    RETURN    ${count}

Click Checkout
    Click    ${CHECKOUT_BUTTON}

Continue Shopping
    Click    ${CONTINUE_SHOPPING}

Verify Product Is In Cart
    [Arguments]    ${product_name}
    ${product_locator}=    Set Variable
    ...    xpath=//div[@class='inventory_item_name' and normalize-space()='${product_name}']
    Wait For Elements State    ${product_locator}    visible    timeout=10s