*** Settings ***
Library    Browser
Library    ExcelLibrary
Resource   ../Variable/RegisterVariable.robot
Library    String

*** Keywords ***
Open Website
    New Browser    ${BROWSER}    headless=False    slowMo=0.3
    New Context    viewport={'width':1280,'height':720}
    New Page       ${URL}    wait_until=domcontentloaded  

Close page1
    Close Browser

Exel open
    Open Excel Document    ${TABLE}    ${SHEET}

Excel Close
    Save Excel Document    ${TABLE}
    Close Current Excel Document

Read Row Excel
    [Arguments]    ${row}
    ${data}  Read Excel Row    ${row}
    RETURN   ${data}

Write Result Register 
    [Arguments]    ${row}    ${column}    ${value}
    Write Excel Cell    ${row}    ${column}    ${value}

Is Empty Value
    [Arguments]    ${value}
    ${str_val}=    Convert To String    ${value}
    IF    '${str_val}' == 'None' or '${str_val}' == ''
        RETURN    ${True}
    END
    RETURN    ${False}

Row Has Empty Required
    [Arguments]    ${data}
    ${required_indices}=    Create List    1    2    3    4
    FOR    ${i}    IN    @{required_indices}
        ${is_empty}=    Is Empty Value    ${data[${i}]}
        IF    ${is_empty}
            RETURN    ${True}
        END
    END
    RETURN    ${False}

Go to Customer Home Page
    Click   ${customerBTU}

Varify title
    ${titletext}   Get Text  ${title} 
    Should Be Equal   ${titletext}    ยินดีต้อนรับสู่ ShaBu

Go to login page  
    Click  ${gotoLogin}

Go to Register page
    Click    ${gotoRegister}

Input Register Data
    [Arguments]    ${data}
    ${phone}=    Convert To String    ${data[4]}
    ${final_phone}=    Evaluate    "0" + "${phone}" if not "${phone}".startswith("0") and "${phone}" != "None" else "${phone}"

    Fill Text    ${customername}           ${data[1]}
    Fill Text    ${customerpassword}       ${data[2]}
    Fill Text    ${realnameCustomer}       ${data[3]}
    Fill Text    ${phonenumberCustomer}    ${final_phone}
    Fill Text    ${ageCustomer}            ${data[5]}
    Fill Text    ${emailCustomer}          ${data[6]}
    
    # กดปุ่ม Submit เสร็จแล้วจบแค่นี้ ไม่ต้องเช็ค Pass/Fail ตรงนี้
    Click    ${submitRegister}


Get Registration Message
    ${actual}=    Set Variable    ${EMPTY}


    # 1) เช็ค error ของฟอร์มทั้งหมด ถ้ามีให้คืนค่า error ที่เจอทั้งหมด
    ${username_error}=    Run Keyword And Return Status    Wait For Elements State    //div[@id='usernameError']    visible    timeout=0.3s
    IF    ${username_error}
        ${text}=    Get Text    //div[@id='usernameError']
        ${actual}=    Catenate    SEPARATOR=    ${actual}    ${text}
    END

    ${password_error}=    Run Keyword And Return Status    Wait For Elements State    //div[@id='passwordError']    visible    timeout=0.3s
    IF    ${password_error}
        ${text}=    Get Text    //div[@id='passwordError']
        ${actual}=    Catenate    SEPARATOR=    ${actual}    ${text}
    END

    ${realname_error}=    Run Keyword And Return Status    Wait For Elements State    //div[@id='nameError']    visible    timeout=0.3s
    IF    ${realname_error}
        ${text}=    Get Text    //div[@id='nameError']
        ${actual}=    Catenate    SEPARATOR=    ${actual}    ${text}
    END

    ${phone_error}=    Run Keyword And Return Status    Wait For Elements State    //div[@id='phoneError']    visible    timeout=0.3s
    IF    ${phone_error}
        ${text}=    Get Text    //div[@id='phoneError']
        ${actual}=    Catenate    SEPARATOR=    ${actual}    ${text}
    END

    ${age_error}=    Run Keyword And Return Status    Wait For Elements State    //div[@id='ageError']    visible    timeout=0.3s
    IF    ${age_error}
        ${text}=    Get Text    //div[@id='ageError']
        ${actual}=    Catenate    SEPARATOR=     ${actual}    ${text}
    END

    ${email_error}=    Run Keyword And Return Status    Wait For Elements State    //div[@id='emailError']    visible    timeout=0.3s
    IF    ${email_error}
        ${text}=    Get Text    //div[@id='emailError']
        ${actual}=    Catenate    SEPARATOR=     ${actual}    ${text}
    END
    ${login_success}=    Run Keyword And Return Status    Wait For Elements State    ${loginPage}    visible    timeout=0.3s
    IF  ${login_success}   
        ${text}=    Get Text    //h2
        ${actual}=    Catenate    SEPARATOR=    ${actual}    ${text}
    END    

    # ถ้ายังไม่มีอะไรเลย ให้คืนค่าเริ่มต้น
    Run Keyword If    '${actual}' == ''    Set Variable    ${actual}    No message found

    RETURN    ${actual}

Verify And Save Result
    [Arguments]    ${row}    ${expected}    ${actual}
    Write Excel Cell    ${row}    9    ${actual}
    ${status}=    Run Keyword And Return Status    Should Be Equal As Strings    ${expected}    ${actual}
    ${result_text}=    Set Variable If    ${status}    Pass    Fail
    Write Excel Cell    ${row}    10    ${result_text}
    Log To Console    Row ${row}: ${result_text}
    Log To Console    -----------------------------------


