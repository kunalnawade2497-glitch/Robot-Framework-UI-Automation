
*** Settings ***
Documentation    End-to-end cart test scenarios.

Resource    ../../resources/pages/cart/cart_page.resource

Test Setup        Prepare Cart Test
Test Teardown    Run Keywords
...              Run Keyword If Test Failed    Capture Failure Screenshot
...              AND    Close Browser Session

*** Test Cases ***

TC_001:Verify_Cart_Page_Navigation
    [Documentation]    Verify navigation to the shopping cart.
    [Tags]    cart    smoke
    Add Product To Cart    ${CHECKOUT_DATA}[product_name]
    Open Shopping Cart
    Verify Cart Page Is Displayed

TC_002:Verify_Product_Details_In_Cart
    [Documentation]    Verify product name, quantity and price.
    [Tags]    cart    regression
    Add Product To Cart    ${CHECKOUT_DATA}[product_name]
    Open Shopping Cart
    Verify Cart Page Is Displayed
    Verify Cart Product Details    ${CHECKOUT_DATA}[product_name]    1
    ${price}=    Get Cart Product Price    ${CHECKOUT_DATA}[product_name]
    Should Not Be Empty    ${price}

TC_003:Verify_Multiple_Products_In_Cart
    [Documentation]    Verify multiple products can be added.
    [Tags]    cart    regression
    Add Product To Cart    ${CHECKOUT_DATA}[product_name]
    Add Product To Cart    ${ALTERNATE_CHECKOUT_DATA}[product_name]

    Open Shopping Cart

    Verify Product Is In Cart    ${CHECKOUT_DATA}[product_name]
    Verify Product Is In Cart    ${ALTERNATE_CHECKOUT_DATA}[product_name]

    ${count}=    Get Cart Product Count
    Should Be Equal As Integers    ${count}    2


TC_004:Verify_Product_Removal_From_Cart
    [Documentation]    Verify product removal from shopping cart.
    [Tags]    cart    regression

    Add Product To Cart    ${CHECKOUT_DATA}[product_name]
    Open Shopping Cart

    Remove First Product From Cart

    ${count}=    Get Cart Product Count
    Should Be Equal As Integers    ${count}    0


TC_005:Verify_Continue_Shopping_Navigation
    [Documentation]    Verify continue shopping navigation.
    [Tags]    cart    regression

    Add Product To Cart    ${CHECKOUT_DATA}[product_name]
    Open Shopping Cart

    Continue Shopping

    Verify Inventory Page Is Displayed
