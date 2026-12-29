*** Settings ***
Documentation       Keywords for the login page.
Library             SeleniumLibrary
Resource            variables.resource


*** Keywords ***
Login With Credentials
    [Documentation]    Enters the username and password, then clicks Login.
    [Arguments]    ${username}    ${password}
    Wait Until Element Is Visible    id:user-name
    Input Text    id:user-name    ${username}
    Input Password    id:password    ${password}
    Click Button    id:login-button

Login As Valid User
    [Documentation]    Logs in with the valid account and confirms the products page loaded.
    Login With Credentials    ${VALID_USER}    ${VALID_PASSWORD}
    Verify Products Page Is Displayed

Verify Products Page Is Displayed
    [Documentation]    Checks the URL, page title and that the product list is shown.
    Wait Until Location Contains    inventory.html
    Element Text Should Be    css:.title    Products
    Element Should Be Visible    css:.inventory_list

Verify Login Error Message
    [Documentation]    Checks the error text and that the user is still on the login page.
    [Arguments]    ${expected}
    Wait Until Element Is Visible    css:[data-test="error"]
    Element Text Should Be    css:[data-test="error"]    ${expected}
    Location Should Be    ${URL}
