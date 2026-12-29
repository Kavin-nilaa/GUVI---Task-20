*** Settings ***
Documentation       Browser setup and teardown keywords shared by all suites.
Library             SeleniumLibrary
Resource            variables.resource


*** Keywords ***
Open Sauce Demo
    [Documentation]    Opens a fresh browser on the login page. Incognito mode and the preferences
    ...    stop Chrome's password popups from blocking clicks. Intended for Chrome.
    ${options}=    Set Variable
    ...    add_argument("--incognito");add_experimental_option("prefs", {"credentials_enable_service": False, "profile.password_manager_leak_detection": False})
    IF    '${HEADLESS}' == 'True'
        ${options}=    Set Variable    ${options};add_argument("--headless=new");add_argument("--window-size=1920,1080")
    END
    Open Browser    ${URL}    ${BROWSER}    options=${options}
    Maximize Browser Window
    Set Selenium Timeout    ${TIMEOUT}

Close Sauce Demo
    [Documentation]    Saves a screenshot if the test failed, then closes the browser.
    Run Keyword If Test Failed    Capture Page Screenshot
    Close All Browsers
