*** Settings ***
Library    String

*** Keywords ***
Decrypt Cipher Text
    [Arguments]    ${encrypted}    ${k}
    ${result}=    Evaluate    ''.join([chr(((ord(ch)-ord('A')-${k}) % 26)+ord('A')) for ch in '${encrypted}'])
    RETURN    ${result}
