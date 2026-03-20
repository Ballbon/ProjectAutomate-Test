*** Settings ***
Library    Browser
Library    ExcelLibrary
Resource   ../Keyword/LoginKeyword.robot
Suite Setup     Run Keywords    Open Website    AND    Exel open
Suite Teardown  Run Keywords    Excel Close    AND   Close page1

*** Test Cases ***
Login Test Page     
    Go to Customer Home Page
    Go to login page
    FOR    ${row}    IN RANGE    2    11
        ${data}    Read Row Excel    ${row}
        Input Login Data    ${data}
        ${expected_result}=   Set Variable   ${data[3]}
        ${actual_result}=    Get Login Message
        Verify And Save Result   ${row}   ${expected_result}    ${actual_result}
        ${is_success}=    Run Keyword And Return Status    Wait For Elements State   //img[@alt='ShaBu Logo']    visible    timeout=1s
        IF    ${is_success}
            Click Logout
            Log To Console  ${is_success}
        ELSE
            Reload
            Wait For Elements State    ${usernameLogin}    visible    5s
            Continue For Loop
        END

    END


