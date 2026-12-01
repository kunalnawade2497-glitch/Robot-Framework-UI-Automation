
*** Settings ***
Resource    ../../resources/common/browser_setup.resource
Resource    ../../resources/pages/login_page.resource

Test Setup       Start Browser
Test Teardown    Close Browser Session

*** Test Cases ***
Verify Successful Login
    [Documentation]    Verify login with valid credentials

    Open Application

    Login With Credentials
    ...    standard_user
    ...    secret_sauce

    ${current_url}=    Get Url
    Should Contain    ${current_url}    inventory.html
