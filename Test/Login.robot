*** Settings ***
Documentation        Validating Login functions
Library        AppiumLibrary
Resource        ../Resource/CommonKeywords.robot
Resource        ../Resource/LoginKeywords.robot
Test Tags        Sanity_Testing


*** Test Cases ***
Verify the application launches successfully
    Given Unleash application is opened
    Then Application should launch successfully

Verify that the user is redirected to Login screen
    Given Pre-login screen is displayed
    When User tap the Profile tab on the navigation bar
    Then User is navigated to Login screen

Verify that the user cannot login with invalid email and password
    Given User is navigated to Login screen
    When Input Invalid User Email Address and Password
    Then Tap Log in Button
    Then Error message displayed for invalid login attempt

Verify that the user can successfully Login using valid email and password
    Given User is navigated to Login screen
    When Input Valid User Email Address and Password
    Then Tap Log in Button
    Then Navigate to Profile screen
    Then User is successfully Logged in using valid credentials



    [Teardown]        Terminate App
