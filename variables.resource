*** Variables ***
# Application and browser settings (override with --variable NAME:value)
${URL}                  https://www.saucedemo.com/
${BROWSER}              chrome
${HEADLESS}             False
${TIMEOUT}              10s

# Credentials (public demo accounts shown on the Sauce Demo login page)
${VALID_USER}           standard_user
${VALID_PASSWORD}       secret_sauce
${INVALID_USER}         invalid_user
${INVALID_PASSWORD}     wrong_password
${LOGIN_ERROR}          Epic sadface: Username and password do not match any user in this service

# Test data
${PRODUCT}              Sauce Labs Backpack
@{PRODUCTS}             Sauce Labs Backpack    Sauce Labs Bike Light    Sauce Labs Bolt T-Shirt
${FIRST_NAME}           Test
${LAST_NAME}            User
${POSTAL_CODE}          600001
