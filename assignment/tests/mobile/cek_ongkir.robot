*** Settings ***
Documentation    Assignment - Mobile Automation: Cek Ongkir on Lion Parcel App
Resource         ../../resources/mobile_keywords.resource
Test Teardown    User Closes Lion Parcel App
Test Tags        mobile    cek_ongkir

*** Test Cases ***
Scenario: Positive Case - Successfully check shipping rates from Semarang Barat to Jagakarsa
    [Documentation]    End-to-end positive case for checking shipping rates matching user exact scenario
    Given User Opens Lion Parcel App
    When User Goes To Cek Ongkir Menu
    And User Sets Origin Location To "semarang barat"
    And User Sets Destination Location To "jagakarsa"
    Then Shipping Rates Options Displayed Should Include "boss pack", "reg pack", "jago pack", "bigpack fast", "bigpack"
