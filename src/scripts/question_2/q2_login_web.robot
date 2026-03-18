*** Settings ***
Resource    ../../resources/keywords/question_2/web_login_keywords.resource
Variables    ../../../data/Web/login_test_data.yaml
Variables    ../../resources/variables/test_mode.yaml

*** Variables ***
${URL}        http://the-internet.herokuapp.com
${BROWSER}    Chrome

*** Test Cases ***
Login Success
    Open Herokuapp Login    ${URL}    ${BROWSER}
    Submit Login Credentials    ${valid_user}[username]    ${valid_user}[password]
    Verify Login Success Message
    web_login_keywords.Logout From Secure Page
    Verify Logout Success Message
    web_login_keywords.Close Test Browser

Login Failed Password Incorrect
    Open Herokuapp Login    ${URL}    ${BROWSER}
    Submit Login Credentials    ${invalid_password}[username]    ${invalid_password}[password]
    Verify Password Invalid Message
    web_login_keywords.Close Test Browser

Login Failed Username Not Found
    Open Herokuapp Login    ${URL}    ${BROWSER}
    Submit Login Credentials    ${invalid_username}[username]    ${invalid_username}[password]
    Verify Username Invalid Message
    web_login_keywords.Close Test Browser

Login Failed Both Invalid
    Open Herokuapp Login    ${URL}    ${BROWSER}
    Submit Login Credentials    ${invalid_both}[username]    ${invalid_both}[password]
    Verify Username Invalid Message
    web_login_keywords.Close Test Browser
