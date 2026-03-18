*** Settings ***
Library    RequestsLibrary
Variables    ../variables/api/api_common.yaml

*** Keywords ***
Create Reqres Session
    [Arguments]    ${alias}=reqres
    ${headers}=    Create Dictionary    x-api-key=reqres-free-v1
    Create Session    ${alias}    ${API_BASE_URL}    headers=${headers}

Get User Profile By Id
    [Arguments]    ${user_id}    ${alias}=reqres
    ${response}=    GET On Session    ${alias}    /api/users/${user_id}    expected_status=any
    RETURN    ${response}
