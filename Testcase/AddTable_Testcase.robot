*** Settings ***
Library    Browser
Library    ExcelLibrary
Resource   ../Keyword/AddTable_Keyword.robot
Suite Setup   Run Keywords   Open Website    AND    Exel open
Suite Teardown    Run Keywords   Excel Close    AND    Close page1
*** Test Cases ***
CashierCheckout
    #Go to Manager
    ${data_for_login}=    Read Row Excel    2
    Login Manager Role   ${data_for_login}  
    
    FOR      ${row}    IN RANGE    2    17
        ${data}    Read Row Excel    ${row}
        Go To AddTable Page
        In Put Add Table Data    ${data}
        ${expected_result}=   Set Variable   ${data[5]}
        ${actual_result}=    Get AddTable Message
        Verify And Save Result   ${row}   ${expected_result}    ${actual_result}
        ${is_success}=    Run Keyword And Return Status    Wait For Elements State   //div[@class='alert alert-success text-center']    visible    timeout=1s
        IF    ${is_success}
            Click    //a[@href='ManageTable']
            Wait For Elements State       //a[@href='gotoAddTable']    visible    timeout=0.5s
            Click    //a[@href='gotoAddTable']
            Wait For Elements State    ${tableNumber}    visible    5s
            Log To Console  ${is_success}
        ELSE
            Reload
            Wait For Elements State    ${tableNumber}    visible    5s
            Continue For Loop
        END
    END