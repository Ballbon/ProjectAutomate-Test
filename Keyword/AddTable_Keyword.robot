*** Settings ***
Library    Browser
Library    ExcelLibrary
Resource   ../Variable/AddTable_Variable.robot
Library    String

*** Keywords ***
Open Website
    New Browser    ${BROWSER}    headless=False    slowMo=0.3s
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
Go to Manager
    Click    ${managerBTU}

Login Manager Role
    [Arguments]    ${data}
    Fill Text    ${usernameLogin}    ${data[1]}
    Fill Text    ${passwordLogin}    ${data[2]}

    Click         ${submitLogin}

Go To AddTable Page
    Click    //a[@href='ManageTable']
    Wait For Elements State       //a[@href='gotoAddTable']    visible    timeout=0.5s
    Click    //a[@href='gotoAddTable']


In Put Add Table Data
    [Arguments]    ${data}
    Fill Text    ${tableNumber}    ${data[3]}
    Fill Text    ${capacity}       ${data[4]}
    Click         ${submitAddTable}

Get AddTable Message
    ${actual}=    Set Variable    ${EMPTY}


    # 1) เช็ค error ของฟอร์มทั้งหมด ถ้ามีให้คืนค่า error ที่เจอทั้งหมด
    ${numberTable_error}=    Run Keyword And Return Status    Wait For Elements State    //div[@id='tablenumberError']    visible    timeout=0.3s
    IF    ${numberTable_error}
        ${text}=    Get Text    //div[@id='tablenumberError']
        ${actual}=    Catenate    SEPARATOR=    ${actual}    ${text}
    END

    ${capacity_error}=    Run Keyword And Return Status    Wait For Elements State    //div[@id='capacityError']    visible    timeout=0.3s
    IF    ${capacity_error}
        ${text}=    Get Text    //div[@id='capacityError']
        ${actual}=    Catenate    SEPARATOR=    ${actual}    ${text}
    END

    ${Duplicate table_error}=    Run Keyword And Return Status    Wait For Elements State    //div[@class='alert alert-danger text-center']   visible    timeout=0.3s
    IF    ${Duplicate table_error}
        ${text}=    Get Text    //div[@class='alert alert-danger text-center']
        ${actual}=    Catenate    SEPARATOR=    ${actual}    ${text}
    END
     ${success}=    Run Keyword And Return Status    Wait For Elements State   //div[@class='alert alert-success text-center']    visible    timeout=0.3s
    IF  ${success}   
        ${text}=    Get Text    //div[@class='alert alert-success text-center']
        ${actual}=    Catenate    SEPARATOR=    ${actual}    ${text}
    END    

    RETURN    ${actual}

    # ถ้ายังไม่มีอะไรเลย ให้คืนค่าเริ่มต้น
    Run Keyword If    '${actual}' == ''    Set Variable    ${actual}    No message found

Verify And Save Result
    [Arguments]    ${row}    ${expected}    ${actual}
    Write Excel Cell    ${row}    7    ${actual}
    ${status}=    Run Keyword And Return Status    Should Be Equal As Strings    ${expected}    ${actual}
    ${result_text}=    Set Variable If    ${status}    Pass    Fail
    Write Excel Cell    ${row}    8    ${result_text}
    Log To Console    Row ${row}: ${result_text}
    Log To Console    -----------------------------------
