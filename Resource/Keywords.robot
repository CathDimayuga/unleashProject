*** Settings ***
Library        AppiumLibrary
Resource        ../Resource/ConfigLocators.robot
Resource        ../Resource/PreLoginLocators.robot
Resource        ../Resource/PostLoginLocators.robot



*** Variables ***
&{USER-CREDS}        userEmail=caath0026@gmail.com            userPassword=Unleash@1234
${TIME_OUT}          10s


*** Keywords ***
###Launch App###
Open Unleash Application
    Open Application        ${REMOTE_URL}        appium:platformName=${PLATFORM_NAME}        appium:deviceName=${DEVICE_NAME}
    ...                     appPackage=${APP_PACKAGE}        appium:automationName=${AUTOMATION_NAME}
    ...                     appActivity=${APP_ACTIVITY}        appium:noReset=${NO_RESET}        autoGrantPermissions=${AUTO_GRANT}
    
   Wait Until Page Contains Element        ${PRELOGIN-FOR YOU-TAB}        ${TIME_OUT}
   
####Login Screen Functions###
Navigate to Login screen
    Click Element        ${PRELOGIN-PROFILE-TAB}
    Wait Until Page Contains        Sign in with your email address        ${TIME_OUT}
Input User Email Address
    Click Element         ${LOGIN-EMAIL-FIELD}
    Input Text            ${LOGIN-EMAIL-FIELD}        ${USER-CREDS}[userEmail]
Input User Password
    Click Element         ${LOGIN-PASSWORD-FIELD}
    Input Text            ${LOGIN-PASSWORD-FIELD}      ${USER-CREDS}[userPassword]
Tap Log in Button
    Expect Element        ${LOGIN-LOGIN-BUTTON}        enabled
    Log To Console        Log in button is enabled
    Expect Element        ${LOGIN-REMEMER ME-TOGGLE}    enabled
    Click Element         ${LOGIN-LOGIN-BUTTON}
Navigate to Profile screen
    Wait Until Page Contains Element        ${NAVBAR-PROFILE-TAB}        ${TIME_OUT}
    Click Element                           ${NAVBAR-PROFILE-TAB}
    Wait Until Page Contains Element        ${PROFILE-PASSPORT-BUTTON}    ${TIME_OUT}


       
   
   
   
 ##########################
Terminate App
    Terminate Application        ${APP_PACKAGE}