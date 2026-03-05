*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}          chrome
${SAUCEDEMO_URL}    https://www.saucedemo.com
${VALID_USER}       standard_user
${VALID_PASSWORD}   secret_sauce

*** Keywords ***
User Is On The SauceDemo Login Page
    Open Browser    ${SAUCEDEMO_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    10s
    Set Selenium Speed    0.3s
    Wait Until Element Is Visible    id=login-button    timeout=15s

User Logs In With Valid Credentials
    Input Text    id=user-name    ${VALID_USER}
    Input Text    id=password    ${VALID_PASSWORD}
    Click Button    id=login-button
    Wait Until Element Is Visible    css=.inventory_list    timeout=15s

User Adds Product "${product_name}" To The Cart
    Wait Until Element Is Visible    id=add-to-cart-${product_name}    timeout=10s
    Click Button    id=add-to-cart-${product_name}
    Sleep    0.5s

User Opens The Shopping Cart
    Click Element    css=.shopping_cart_link
    Wait Until Location Contains    cart    timeout=15s
    Wait Until Element Is Visible    css=.cart_list    timeout=15s

User Proceeds To Checkout
    Scroll Element Into View    id=checkout
    Wait Until Element Is Visible    id=checkout    timeout=10s
    Click Element    id=checkout
    Wait Until Location Contains    checkout-step-one    timeout=15s
    Wait Until Element Is Visible    id=first-name    timeout=15s

User Fills In Checkout Information
    [Arguments]    ${first_name}=John    ${last_name}=Doe    ${postal_code}=12345
    Wait Until Element Is Visible    id=first-name    timeout=10s
    Input Text    id=first-name    ${first_name}
    Input Text    id=last-name    ${last_name}
    Input Text    id=postal-code    ${postal_code}
    Click Element    id=continue
    Wait Until Location Contains    checkout-step-two    timeout=15s
    Wait Until Element Is Visible    css=.summary_info    timeout=15s

User Completes The Order
    Scroll Element Into View    id=finish
    Wait Until Element Is Visible    id=finish    timeout=10s
    Click Element    id=finish
    Wait Until Location Contains    checkout-complete    timeout=15s
    Wait Until Element Is Visible    css=.complete-header    timeout=15s

The Order Confirmation Page Is Displayed
    Element Should Contain    css=.complete-header    Thank you for your order!

The Cart Badge Should Show "${count}" Item
    Wait Until Element Is Visible    css=.shopping_cart_badge    timeout=10s
    Element Text Should Be    css=.shopping_cart_badge    ${count}

User Should See Product "${product_name}" In The Cart
    Wait Until Page Contains    ${product_name}    timeout=10s

User Closes The Browser
    Close Browser
