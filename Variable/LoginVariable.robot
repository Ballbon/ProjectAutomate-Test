*** Variables ***
${BROWSER}    chromium
${URL}        http://localhost:8081/shabu/

${TABLE}      C://ProjectAutomate Test//Data//loginTest.xlsx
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
${gotoCashier}            //button[@class='role-button cashier']
${cashierName}            //input[@id='usernameInput']
${cashierPass}            //input[@id='passwordInput']
${cashierInfor}           //div[@class='user-info']
${listOrder}              //i[@class='fas fa-receipt']
${gotobill}               //tbody/tr[2]/td[5]/a
${editpackage}            //tbody[1]/tr[1]/td[3]/input[1]
${editobj1}               //tbody[1]/tr[2]/td[3]/input[1]
${gettotal}               //span[@id='grandTotal']        
${submitOrder}            //button[@class='btn btn-success']
${receiptPage}            //div[@class='store-info']
${total}                  //span[@class='amount']
${backHomeBTU}            //a[@class='btn-home']