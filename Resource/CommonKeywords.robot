*** Settings ***
Library        AppiumLibrary
Resource        ../Resource/ConfigLocators.robot
Resource        ../Resource/PreLoginLocators.robot
Resource        ../Resource/PostLoginLocators.robot



*** Variables ***
${TIME_OUT}          10s

*** Keywords ***
###Verify the application launches successfully###
Given Unleash application is opened
    Open Application        ${REMOTE_URL}        appium:platformName=${PLATFORM_NAME}        appium:deviceName=${DEVICE_NAME}
    ...                     appPackage=${APP_PACKAGE}        appium:automationName=${AUTOMATION_NAME}
    ...                     appActivity=${APP_ACTIVITY}        appium:noReset=${NO_RESET}        autoGrantPermissions=${AUTO_GRANT}
    
   Wait Until Page Contains Element        ${PRELOGIN-FOR YOU-TAB}        ${TIME_OUT}

Then Application should launch successfully
    Log To Console        Application launches successfully

 ##########################
Terminate App
    Terminate Application        ${APP_PACKAGE}

