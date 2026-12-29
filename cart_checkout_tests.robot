*** Settings ***
Documentation       Cart and checkout scenarios.
Resource            ../resources/common.resource
Resource            ../resources/login_keywords.resource
Resource            ../resources/shop_keywords.resource
Test Setup          Open Sauce Demo
Test Teardown       Close Sauce Demo


*** Test Cases ***
TC03 Add A Product And Verify Cart
    [Documentation]    One added product is listed correctly in the cart.
    [Tags]    cart
    Login As Valid User
    Add Product To Cart    ${PRODUCT}
    Verify Cart Badge Count    1
    Open Cart
    Verify Listed Items    ${PRODUCT}

TC04 Add Multiple Products And Verify Checkout Summary
    [Documentation]    Correct items and quantities appear in the checkout summary.
    [Tags]    checkout
    Login As Valid User
    Add Products To Cart    @{PRODUCTS}
    Verify Cart Badge Count    3
    Open Cart
    Verify Listed Items    @{PRODUCTS}
    Proceed To Checkout Summary    ${FIRST_NAME}    ${LAST_NAME}    ${POSTAL_CODE}
    Verify Listed Items    @{PRODUCTS}
