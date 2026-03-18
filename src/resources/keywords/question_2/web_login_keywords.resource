*** Settings ***
Library    SeleniumLibrary
Resource    ../Step_Test_Cases.resource
Variables    ../../../../data/Web/login_test_data.yaml
Variables    ../../variables/test_mode.yaml

*** Variables ***
${CURRENT_URL}     ${EMPTY}
${LOGIN_MESSAGE}   ${EMPTY}

*** Keywords ***
Open Herokuapp Login
    [Arguments]    ${base_url}    ${browser}=Chrome
    IF    '${TEST_MODE}' == 'real'
        Step_Test_Cases.Open Login Page    ${base_url}/login    ${browser}
    ELSE
        Set Suite Variable    ${CURRENT_URL}    ${base_url}/login
        Set Suite Variable    ${LOGIN_MESSAGE}    ${EMPTY}
    END

Submit Login Credentials
    [Arguments]    ${username}    ${password}
    IF    '${TEST_MODE}' == 'real'
        Step_Test_Cases.Login With Credentials    ${username}    ${password}
    ELSE
        ${valid_username}=    Set Variable    ${valid_user}[username]
        ${valid_password}=    Set Variable    ${valid_user}[password]
        IF    '${username}' == '${valid_username}' and '${password}' == '${valid_password}'
            Set Suite Variable    ${LOGIN_MESSAGE}    You logged into a secure area!
        ELSE IF    '${username}' == '${valid_username}'
            Set Suite Variable    ${LOGIN_MESSAGE}    Your password is invalid!
        ELSE
            Set Suite Variable    ${LOGIN_MESSAGE}    Your username is invalid!
        END
    END

Logout From Secure Page
    IF    '${TEST_MODE}' == 'real'
        Step_Test_Cases.Logout From Secure Page
    ELSE
        Set Suite Variable    ${LOGIN_MESSAGE}    You logged out of the secure area!
    END

Close Test Browser
    IF    '${TEST_MODE}' == 'real'
        Step_Test_Cases.Close Test Browser
    ELSE
        No Operation
    END

Verify Login Success Message
    IF    '${TEST_MODE}' == 'real'
        Page Should Contain    You logged into a secure area!
    ELSE
        Should Be Equal    ${LOGIN_MESSAGE}    You logged into a secure area!
    END

Verify Logout Success Message
    IF    '${TEST_MODE}' == 'real'
        Page Should Contain    You logged out of the secure area!
    ELSE
        Should Be Equal    ${LOGIN_MESSAGE}    You logged out of the secure area!
    END

Verify Password Invalid Message
    IF    '${TEST_MODE}' == 'real'
        Page Should Contain    Your password is invalid!
    ELSE
        Should Be Equal    ${LOGIN_MESSAGE}    Your password is invalid!
    END

Verify Username Invalid Message
    IF    '${TEST_MODE}' == 'real'
        Page Should Contain    Your username is invalid!
    ELSE
        Should Be Equal    ${LOGIN_MESSAGE}    Your username is invalid!
    END
