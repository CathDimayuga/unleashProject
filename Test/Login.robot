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

Verify that the user cannot login with invalid email and password
    [Documentation]    Verify error message is shown for invalid credentials
    Click Element    ${LOGIN-EMAIL-FIELD}
    Input Text    ${LOGIN-EMAIL-FIELD}    invalid@email.com
    Click Element    ${LOGIN-PASSWORD-FIELD}
    Input Text    ${LOGIN-PASSWORD-FIELD}    wrongpassword
    Tap Log in Button
    Wait Until Page Contains    Invalid Username and Password    ${TIME_OUT}
    Log To Console    Invalid login attempt correctly handled

Verify that the user can successfully Login using valid email and password
    Click Element    ${LOGIN-EMAIL-FIELD}
    Clear Text       ${LOGIN-EMAIL-FIELD}
    Input User Email Address
    Click Element    ${LOGIN-PASSWORD-FIELD}
    Clear Text       ${LOGIN-PASSWORD-FIELD}
    Input User Password
    Tap Log in Button
    Navigate to Profile screen
    Log To Console        User successfully Logged in using valid credentials



    [Teardown]        Terminate App
