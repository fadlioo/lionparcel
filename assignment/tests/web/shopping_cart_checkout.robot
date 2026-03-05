*** Settings ***
Documentation    Assignment 2a - Web Automation: Shopping Cart Checkout on SauceDemo
Resource         ../../resources/web_keywords.resource
Test Teardown    User Closes The Browser
Test Tags        web    checkout

*** Test Cases ***
Scenario: Complete Shopping Cart Checkout With Single Product
    [Documentation]    End-to-end test for the complete checkout journey with a single item
    Given User Is On The SauceDemo Login Page
    When User Logs In With Valid Credentials
    And User Adds Product "sauce-labs-backpack" To The Cart
    And The Cart Badge Should Show "1" Item
    And User Opens The Shopping Cart
    And User Should See Product "Sauce Labs Backpack" In The Cart
    And User Proceeds To Checkout
    And User Fills In Checkout Information    John    Doe    12345
    And User Completes The Order
    Then The Order Confirmation Page Is Displayed

Scenario: Complete Shopping Cart Checkout With Multiple Products
    [Documentation]    End-to-end test for the complete checkout journey with multiple items
    Given User Is On The SauceDemo Login Page
    When User Logs In With Valid Credentials
    And User Adds Product "sauce-labs-backpack" To The Cart
    And User Adds Product "sauce-labs-bike-light" To The Cart
    And The Cart Badge Should Show "2" Item
    And User Opens The Shopping Cart
    And User Should See Product "Sauce Labs Backpack" In The Cart
    And User Should See Product "Sauce Labs Bike Light" In The Cart
    And User Proceeds To Checkout
    And User Fills In Checkout Information    Jane    Smith    67890
    And User Completes The Order
    Then The Order Confirmation Page Is Displayed
