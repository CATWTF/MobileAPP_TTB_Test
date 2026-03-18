*** Keywords ***
Validate User Profile Data
    [Arguments]    ${json_data}    ${id}    ${email}    ${first_name}    ${last_name}    ${avatar}
    Should Be Equal As Integers    ${json_data}[data][id]    ${id}
    Should Be Equal    ${json_data}[data][email]    ${email}
    Should Be Equal    ${json_data}[data][first_name]    ${first_name}
    Should Be Equal    ${json_data}[data][last_name]    ${last_name}
    Should Be Equal    ${json_data}[data][avatar]    ${avatar}

Validate Not Found Response
    [Arguments]    ${status_code}    ${body}
    Should Be Equal As Integers    ${status_code}    404
    Should Be Equal    ${body}    {}
