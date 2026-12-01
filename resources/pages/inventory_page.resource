*** Settings ***
Library    Browser

*** Variables ***
${PRODUCT_TITLE}       [data-test="title"]
${PRODUCT_ITEMS}      [data-test="inventory-item"]
${ADD_TO_CART_BUTTON}    [data-test^="add-to-cart"]
${CART_ICON}           [data-test="shopping-cart-link"]

*** Keywords ***
Verify Inventory Page Is Displayed
    Wait For Elements State    ${PRODUCT_TITLE}    visible    timeout=10s
    Get Text    ${PRODUCT_TITLE}    ==    Products

Get Product Count
    ${count}=    Get Element Count    ${PRODUCT_ITEMS}
    RETURN    ${count}

Add First Product To Cart
    Click    ${ADD_TO_CART_BUTTON} >> nth=0

Open Shopping Cart
    Click    ${CART_ICON}

Add Product To Cart
    [Arguments]    ${product_name}
    ${product_container}=    Set Variable
    ...    xpath=//div[normalize-space()='${product_name}']/ancestor::div[@class='inventory_item']//button[normalize-space()='Add to cart']
    Click    ${product_container}