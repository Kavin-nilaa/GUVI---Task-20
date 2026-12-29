*** Settings ***
Documentation       Keywords for the products, cart and checkout pages.
Library             SeleniumLibrary
Library             String
Resource            variables.resource


*** Keywords ***
Add Product To Cart
    [Documentation]    Clicks "Add to cart" for the product. The button id is the product
    ...    name in lower case with spaces replaced by hyphens.
    [Arguments]    ${product}
    ${slug}=    Convert To Lower Case    ${product}
    ${slug}=    Replace String    ${slug}    ${SPACE}    -
    Click Button    id:add-to-cart-${slug}
    Wait Until Page Contains Element    id:remove-${slug}

Add Products To Cart
    [Documentation]    Adds every product passed to the keyword.
    [Arguments]    @{products}
    FOR    ${product}    IN    @{products}
        Add Product To Cart    ${product}
    END

Verify Cart Badge Count
    [Documentation]    Checks the number shown on the cart icon.
    [Arguments]    ${count}
    Element Text Should Be    css:.shopping_cart_badge    ${count}

Open Cart
    [Documentation]    Opens the cart page from the header icon.
    Click Element    css:.shopping_cart_link
    Wait Until Location Contains    cart.html

Verify Listed Items
    [Documentation]    Checks that exactly the expected products are listed, each with
    ...    quantity 1. Works on both the cart page and the checkout summary.
    [Arguments]    @{products}
    ${expected_count}=    Get Length    ${products}
    Wait Until Element Is Visible    css:.cart_item
    ${actual_count}=    Get Element Count    css:.cart_item
    Should Be Equal As Integers    ${actual_count}    ${expected_count}
    FOR    ${product}    IN    @{products}
        ${row}=    Set Variable    xpath://div[@class="cart_item"][.//div[@class="inventory_item_name" and text()="${product}"]]
        Page Should Contain Element    ${row}
        Element Text Should Be    ${row}//div[@class="cart_quantity"]    1
    END

Proceed To Checkout Summary
    [Documentation]    From the cart, fills in customer details and continues to the summary.
    [Arguments]    ${first}    ${last}    ${postal}
    Click Button    id:checkout
    Wait Until Element Is Visible    id:first-name
    Input Text    id:first-name    ${first}
    Input Text    id:last-name    ${last}
    Input Text    id:postal-code    ${postal}
    Click Button    id:continue
    Wait Until Location Contains    checkout-step-two.html
