
*** Settings ***
Resource    ../../resources/common/browser_setup.resource
Resource    ../../resources/pages/login/login_page.resource
Resource    ../../resources/pages/inventory/inventory_page.resource
Resource    ../../resources/pages/cart/cart_page.resource
Resource    ../../resources/pages/checkout/checkout_page.resource

*** Test Cases ***
TC_001:Verify Complete Purchase Flow
    [Documentation]    Verify login, product selection, cart and checkout
     ${checkout}=    Get Test Data    checkout.json    standard_checkout
     Start Browser
     [Tags]    smoke   regression   e2e
    TRY
        Open Application

        # Step 1: Login
        Loging In To Application   standard_user    secret_sauce

        Add Product To Cart    ${checkout}[product_name]

        Open Shopping Cart
        Verify Cart Page Is Displayed
        Verify Cart Contains Products

        Click Checkout
        Verify Checkout Page Is Displayed

        Enter Checkout Information
        ...    ${checkout}[first_name]
        ...    ${checkout}[last_name]
        ...    ${checkout}[postal_code]

        Click Continue
        Verify Checkout Overview Is Displayed

        Click Finish
        Verify Order Is Completed

    FINALLY
        Close Browser Session
    END