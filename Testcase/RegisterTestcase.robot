*** Settings ***
Library    Browser
Library    ExcelLibrary
Resource   ../Keyword/RegisterKeyword.robot
Suite Setup     Run Keywords    Open Website    AND    Exel open
Suite Teardown  Run Keywords    Excel Close    AND   Close page1

*** Test Cases ***
Register Test Page     
    Go to Customer Home Page
    Go to login page
    Go to Register page

    FOR    ${row}    IN RANGE    2    30
        ${data}    Read Row Excel    ${row}
        Input Register Data    ${data}
        ${expected_result}=   Set Variable   ${data[7]}
        ${actual_result}=    Get Registration Message

        # บันทึกผลลัพธ์ (เทียบกับ expected ใน Excel)
        Verify And Save Result   ${row}   ${expected_result}    ${actual_result}

        # ถ้าเจอข้อความหน้า login (เช่น "เข้าสู่ระบบลูกค้า") ให้ถือว่า register สำเร็จ
        ${is_success}=    Run Keyword And Return Status    Wait For Elements State    ${loginPage}    visible    timeout=1s
        IF    ${is_success}
            Go to Register page
            Wait For Elements State    ${customername}    visible    5s
            Log To Console  ${is_success}
        ELSE
            Reload
            Wait For Elements State    ${customername}    visible    5s
            Continue For Loop
        END

    END

