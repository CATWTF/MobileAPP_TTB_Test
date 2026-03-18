*** Settings ***
Resource    ../../../init.resource
Resource    ../../resources/keywords/question_5/cipher_keywords.resource

*** Test Cases ***
Decrypt Cipher Counterclockwise
    ${decrypted}=    Decrypt Cipher Text    VTAOG    2
    Should Be Equal    ${decrypted}    TRYME
