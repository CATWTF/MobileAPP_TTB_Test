*** Settings ***
Library    Collections

*** Keywords ***
Find Duplicate Items
    [Arguments]    ${list_a}    ${list_b}
    ${duplicates}=    Create List
    FOR    ${item}    IN    @{list_a}
        ${exists}=    Run Keyword And Return Status    List Should Contain Value    ${list_b}    ${item}
        IF    ${exists}
            Append To List    ${duplicates}    ${item}
        END
    END
    RETURN    ${duplicates}
