*** Settings ***
Resource    ../../../init.resource
Resource    ../../resources/keywords/question_3/api_user_keywords.resource
Variables    ../../../data/api/users_test_data.yaml
Variables    ../../resources/variables/test_mode.yaml

*** Test Cases ***
Get User Profile Success
    ${status_code}    ${json}=    Get Existing User Profile    ${existing_user}[id]
    IF    '${TEST_MODE}' == 'real' and (${status_code} == 401 or ${status_code} == 403)
        Skip    Reqres API is not accessible from this environment (${status_code})
    END
    Should Be Equal As Integers    ${status_code}    200
    Validate User Profile Data
    ...    ${json}
    ...    ${existing_user}[id]
    ...    ${existing_user}[email]
    ...    ${existing_user}[first_name]
    ...    ${existing_user}[last_name]
    ...    ${existing_user}[avatar]

Get User Profile Not Found
    ${status_code}    ${json}=    Get Missing User Profile    ${missing_user}[id]
    IF    '${TEST_MODE}' == 'real' and (${status_code} == 401 or ${status_code} == 403)
        Skip    Reqres API is not accessible from this environment (${status_code})
    END
    Should Be Equal As Integers    ${status_code}    404
    Should Be Empty    ${json}

Get User Profile Not Found Edge Zero
    ${status_code}    ${json}=    Get Missing User Profile    ${edge_missing_user}[id]
    IF    '${TEST_MODE}' == 'real' and (${status_code} == 401 or ${status_code} == 403)
        Skip    Reqres API is not accessible from this environment (${status_code})
    END
    Should Be Equal As Integers    ${status_code}    404
    Should Be Empty    ${json}
