*** Settings ***
Library    Browser
Library    ExcelLibrary
Resource   ../Variable/LoginVariable.robot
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

Input Login Data
    [Arguments]    ${data}
    
    Fill Text    ${usernameLogin}           ${data[1]}
    Fill Text    ${passwordLogin}           ${data[2]}

    
    Click    ${submitLogin}

Get Login Message
    ${actual}=    Set Variable    ${EMPTY}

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
    
    ${err_wrong}=   Run Keyword And Return Status    Wait For Elements State    ${errorLoginmiss}            visible    0.3s
    IF    ${err_wrong}
        ${text}=    Get Text    ${errorLoginmiss}
        ${actual}=    Catenate    SEPARATOR=    ${actual}    ${text}
    END
    ${login_success}=    Run Keyword And Return Status    Wait For Elements State    ${loguotBTU}    visible    timeout=0.3s
    IF  ${login_success}   
        ${text}=    Get Text    //h1
        ${actual}=    Catenate    SEPARATOR=    ${actual}    ${text}
    END    

    RETURN    ${actual}
    Run Keyword If    '${actual}' == ''    Set Variable    ${actual}    No message found

Verify And Save Result
    [Arguments]    ${row}    ${expected}    ${actual}
    Write Excel Cell    ${row}    5    ${actual}
    ${status}=    Run Keyword And Return Status    Should Be Equal As Strings    ${expected}    ${actual}
    ${result_text}=    Set Variable If    ${status}    Pass    Fail
    Write Excel Cell    ${row}    6    ${result_text}
    Log To Console    Row ${row}: ${result_text}
    Log To Console    -----------------------------------

Click Logout
    Click    ${loguotBTU}
