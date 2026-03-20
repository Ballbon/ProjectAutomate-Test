*** Variables ***
${BROWSER}    chromium
${URL}        http://localhost:8081/shabu/

${TABLE}      C://ProjectAutomate Test//Data//AddTable.xlsx
${SHEET}      Sheet1
${customerBTU}            //i[@class='fas fa-user']
${title}                  //h1[@class='hero-title']
${gotoLogin}              //a[@class='logout-btn']
${loginPage}              //div[@class='login-section']
${usernameLogin}          //input[@id='usernameInput']
${passwordLogin}          //input[@id='passwordInput']
${submitLogin}            //button[@id='loginBtn']
${loguotBTU}              //a[@class='logout-btn']
${gotoRegister}           //div[@class='register-link']/a
${customername}           //input[@id='username']    
${customerpassword}       //input[@id='password']
${realnameCustomer}       //input[@id='name']
${phonenumberCustomer}    //input[@id='phonenumber']
${ageCustomer}            //input[@id='age']
${emailCustomer}          //input[@id='email']
${errorCustomername}      //div[@id='usernameError']
${errorCustomerpassword}  //div[@id='passwordError']
${errorCustomerphone}     //div[@id='phoneError']
${errorCustomerage}       //div[@id='ageError']
${errorCustomeremail}     //div[@id='emailError']
${errorLoginmiss}         //div[@id='errorAlert']
${submitRegister}         //button[@type='submit']        
${submitOrder}            //button[@class='btn btn-success']
${receiptPage}            //div[@class='store-info']
${total}                  //span[@class='amount']
${backHomeBTU}            //a[@class='btn-home']
${managerBTU}             //button[@class='role-button manager']
${tableNumber}            //input[@id='tablenumber']
${capacity}               //input[@id='capacity']
${submitAddTable}         //button[@type='submit']