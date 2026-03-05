*** Settings ***
Documentation    Assignment 1 - API Test: POST Create User on ReqRes API
Resource         ../../resources/api_keywords.resource
Test Tags        api    create-user

*** Test Cases ***
Scenario: Create A New User Successfully
    [Documentation]    Verify that POST /api/users creates a new user and returns 201
    Given The Reqres API Base URL Is Set
    When I Send A POST Request To Create User With Name "morpheus" And Job "leader"
    Then The Response Status Code Should Be "201"
    And The Response Should Contain Created User With Name "morpheus"
    And The Response Should Contain Created User With Job "leader"
    And The Response Should Contain Id
    And The Response Should Contain Created At Timestamp

Scenario: Create Another User With Different Data
    [Documentation]    Verify that POST /api/users works with different user data
    Given The Reqres API Base URL Is Set
    When I Send A POST Request To Create User With Name "neo" And Job "the one"
    Then The Response Status Code Should Be "201"
    And The Response Should Contain Created User With Name "neo"
    And The Response Should Contain Created User With Job "the one"
    And The Response Should Contain Id
    And The Response Should Contain Created At Timestamp
