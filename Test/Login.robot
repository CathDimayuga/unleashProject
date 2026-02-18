*** Settings ***
Documentation        Validating Login functions
Library        AppiumLibrary
Resource        ../Resource/Keywords.robot
Test Tags        Sanity_Testing


*** Test Cases ***
Verify the application launches successfully
    Open Unleash Application
    Log To Console        Application launches successfully

Verify that the user is redirected to Login screen
    Navigate to Login screen
    Log To Console        User is navigated to Login screen

Verify that the user can successfully Login
    Input User Email Address
    Input User Password
    Tap Log in Button
    Navigate to Profile screen
    Log To Console        User successfully Logged in
    
    
    
    [Teardown]        Terminate App

