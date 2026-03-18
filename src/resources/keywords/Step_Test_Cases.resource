*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Open Login Page
    [Arguments]    ${url}    ${browser}=Chrome
    ${status}    ${message}=    Run Keyword And Ignore Error    Open Browser    ${url}    ${browser}
    IF    '${status}' == 'FAIL'
        ${status}    ${message}=    Run Keyword And Ignore Error    Open Browser    ${url}    edge
    END
    IF    '${status}' == 'FAIL'
        Skip    WebDriver is not available for this environment: ${message}
    END
    Maximize Browser Window

Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text    id=username    ${username}
    Input Text    id=password    ${password}
    Click Button    xpath=//button[@type='submit']

Logout From Secure Page
    Click Element    xpath=//a[@href='/logout']

Close Test Browser
    Close Browser
