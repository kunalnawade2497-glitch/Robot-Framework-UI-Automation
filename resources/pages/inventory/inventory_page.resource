*** Settings ***
Library      Browser
Variables    inventory_variables.py
Library      inventory_variables.py

*** Keywords ***
Verify Inventory Page Is Displayed
    Wait For Elements State    ${PAGE_TITLE}    visible    timeout=10s
    Get Text    ${PAGE_TITLE}    ==    Products

Get Product Count
    ${count}=    Get Element Count    ${PRODUCT_ITEMS}
    RETURN    ${count}

Open Shopping Cart
    Click    ${CART_ICON}

Add Product To Cart
    [Arguments]    ${product_name}
    ${locator}=    Get Add To Cart Locator    ${product_name}
    Wait For Elements State    ${locator}    visible    timeout=10s
    Click    ${locator}

Remove Product From Cart
    [Arguments]    ${product_name}
    ${locator}=    Get Remove Product Locator    ${product_name}
    Click    ${locator}

Verify Cart Badge Count
    [Arguments]    ${expected_count}
    ${actual_count}=    Get Text    ${CART_BADGE}
    Should Be Equal As Integers    ${actual_count}    ${expected_count}