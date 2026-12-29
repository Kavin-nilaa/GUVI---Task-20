# Sauce Demo Automation - Robot Framework (PAT Task-20)

Keyword-driven UI tests for https://www.saucedemo.com/ using SeleniumLibrary.

## Structure
    resources/   variables, browser setup, login and shopping keywords
    tests/       login_tests.robot, cart_checkout_tests.robot

## Test cases
| ID | Scenario |
|----|----------|
| TC01 | Valid login lands on the products page |
| TC02 | Invalid login shows an error |
| TC03 | Added product is listed in the cart |
| TC04 | Multiple products and quantities appear in the checkout summary |

## Setup (needs Python and Google Chrome)
    python3 -m venv .venv
    source .venv/bin/activate        # Windows: .venv\Scripts\activate
    pip install -r requirements.txt

## Run
    robot -d results tests
    robot -d results --variable HEADLESS:True tests
    robot -d results --include checkout tests

Open results/report.html and results/log.html for the reports.
