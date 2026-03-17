*** Settings ***
Library        AppiumLibrary
Resource        ../Resource/ConfigLocators.robot
Resource        ../Resource/PreLoginLocators.robot
Resource        ../Resource/PostLoginLocators.robot



*** Variables ***
&{VALID-USER-CREDS}        userEmail=caath0026@gmail.com            userPassword=Unleash@1234
&{INVALID-USER-CREDS}        InvalidUserEmail=invalid@email.com            InvalidUserPassword=wrongpassword
${TIME_OUT}          10s


*** Keywords ***
###Pre-Login Screen Functions###
Given Pre-login screen is displayed
    Wait Until Page Contains Element        ${PRELOGIN-FOR YOU-TAB}        ${TIME_OUT}
    Log To Console        User is on Pre-login screen

When User tap the Profile tab on the navigation bar
    Click Element        ${PRELOGIN-PROFILE-TAB}

####Login Screen Functions###
Then User is navigated to Login screen
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Sign in with your email address    ${TIME_OUT}
    Run Keyword If    '${status}' == 'PASS'    Log To Console    User is navigated to Login screen
    Run Keyword If    '${status}' == 'FAIL'    Log To Console    ERROR: User is not redirected to Login screen
    Should Be True    ${status}

Given User is navigated to Login screen
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Sign in with your email address    ${TIME_OUT}
    Run Keyword If    '${status}' == 'PASS'    Log To Console    User is navigated to Login screen
    Run Keyword If    '${status}' == 'FAIL'    Log To Console    ERROR: User is not redirected to Login screen
    Should Be True    ${status}

When Input Valid User Email Address and Password
    Click Element         ${LOGIN-EMAIL-FIELD}
    Clear Text            ${LOGIN-EMAIL-FIELD}
    Input Text            ${LOGIN-EMAIL-FIELD}        ${VALID-USER-CREDS}[userEmail]
    Click Element         ${LOGIN-PASSWORD-FIELD}
    Clear Text            ${LOGIN-PASSWORD-FIELD}
    Input Text            ${LOGIN-PASSWORD-FIELD}      ${VALID-USER-CREDS}[userPassword]
    Hide Keyboard

When Input Invalid User Email Address and Password
    Click Element         ${LOGIN-EMAIL-FIELD}
    Input Text            ${LOGIN-EMAIL-FIELD}        ${INVALID-USER-CREDS}[InvalidUserEmail]
    Click Element         ${LOGIN-PASSWORD-FIELD}
    Input Text            ${LOGIN-PASSWORD-FIELD}      ${INVALID-USER-CREDS}[InvalidUserPassword]
    Hide Keyboard

Then Tap Log in Button
    Expect Element        ${LOGIN-LOGIN-BUTTON}        enabled
    Log To Console        Log in button is enabled
    Expect Element        ${LOGIN-REMEMER ME-TOGGLE}    enabled
    Click Element         ${LOGIN-LOGIN-BUTTON}

Then Error message displayed for invalid login attempt
    Wait Until Page Contains    Invalid Username and Password    ${TIME_OUT}
    Log To Console    Invalid login attempt correctly handled

Then Navigate to Profile screen
    Wait Until Page Contains Element        ${NAVBAR-PROFILE-TAB}        ${TIME_OUT}
    Click Element                           ${NAVBAR-PROFILE-TAB}
    Wait Until Page Contains Element        ${PROFILE-PASSPORT-BUTTON}    ${TIME_OUT}

Then User is successfully Logged in using valid credentials
    Log To Console        User successfully Logged in using valid credentials
