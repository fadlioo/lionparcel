*** Settings ***
Documentation    Assignment 1 - API Test: GET Single User from ReqRes API
Resource         ../../resources/api_keywords.resource
Test Tags        api    get-user

*** Test Cases ***
Scenario: Get Single User Successfully
    [Documentation]    Verify that GET /api/users/2 returns the correct user data
    Given The Reqres API Base URL Is Set
    When I Send A GET Request To Single User With Id "2"
    Then The Response Status Code Should Be "200"
    And The Response Should Contain User Data
    And The Response Should Contain User Id "2"
    And The Response Should Contain Email "janet.weaver@reqres.in"
    And The Response Should Contain First Name "Janet"
    And The Response Should Contain Last Name "Weaver"

Scenario: Get Single User With Valid Id Returns Correct Structure
    [Documentation]    Verify that the response structure contains data with expected fields
    Given The Reqres API Base URL Is Set
    When I Send A GET Request To Single User With Id "1"
    Then The Response Status Code Should Be "200"
    And The Response Should Contain User Data
    And The Response Should Contain User Id "1"
