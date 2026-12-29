*** Settings ***
Documentation       Valid and invalid login scenarios.
Resource            ../resources/common.resource
Resource            ../resources/login_keywords.resource
Test Setup          Open Sauce Demo
Test Teardown       Close Sauce Demo


*** Test Cases ***
TC01 Login With Valid Credentials
    [Documentation]    A valid user lands on the products page.
    [Tags]    login    positive
    Login With Credentials    ${VALID_USER}    ${VALID_PASSWORD}
    Verify Products Page Is Displayed

TC02 Login With Invalid Credentials
    [Documentation]    Invalid credentials show an error message.
    [Tags]    login    negative
    Login With Credentials    ${INVALID_USER}    ${INVALID_PASSWORD}
    Verify Login Error Message    ${LOGIN_ERROR}
