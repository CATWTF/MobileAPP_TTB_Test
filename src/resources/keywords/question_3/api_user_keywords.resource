*** Settings ***
Resource    ../api.common.resource
Variables    ../../../../data/api/users_test_data.yaml
Variables    ../../variables/test_mode.yaml

*** Keywords ***
Get Existing User Profile
    [Arguments]    ${user_id}
    IF    '${TEST_MODE}' == 'real'
        Create Reqres Session
        ${response}=    Get User Profile By Id    ${user_id}
        ${status_code}=    Set Variable    ${response.status_code}
        ${response_json}=    Set Variable    ${response.json()}
        RETURN    ${status_code}    ${response_json}
    ELSE
        Should Be Equal As Integers    ${user_id}    ${existing_user}[id]
        ${user_data}=    Create Dictionary
        ...    id=${existing_user}[id]
        ...    email=${existing_user}[email]
        ...    first_name=${existing_user}[first_name]
        ...    last_name=${existing_user}[last_name]
        ...    avatar=${existing_user}[avatar]
        ${response_json}=    Create Dictionary    data=${user_data}
        RETURN    200    ${response_json}
    END

Get Missing User Profile
    [Arguments]    ${user_id}
    IF    '${TEST_MODE}' == 'real'
        Create Reqres Session
        ${response}=    Get User Profile By Id    ${user_id}
        ${status_code}=    Set Variable    ${response.status_code}
        ${response_json}=    Set Variable    ${response.json()}
        RETURN    ${status_code}    ${response_json}
    ELSE
        Should Not Be Equal As Integers    ${user_id}    ${existing_user}[id]
        ${response_json}=    Create Dictionary
        RETURN    404    ${response_json}
    END
