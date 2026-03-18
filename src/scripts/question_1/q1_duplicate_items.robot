*** Settings ***
Resource    ../../../init.resource
Resource    ../../resources/keywords/question_1/list_duplicate_keywords.resource

*** Variables ***
@{LIST_A}    1    2    3    5    6    8    9
@{LIST_B}    3    2    1    5    6    0

*** Test Cases ***
Check Duplicate Items From List A And List B
    ${duplicates}=    Find Duplicate Items    ${LIST_A}    ${LIST_B}
    ${expected}=    Create List    1    2    3    5    6
    Log    ${duplicates}
    Should Be Equal    ${duplicates}    ${expected}
