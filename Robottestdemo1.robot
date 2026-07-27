*** Settings ***
Documentation     To validate the Login form
Library    SeleniumLibrary
Test Teardown    Close Browser
Resource            resource.robot

*** Variables ***
${Error_message_Login}    css:.alert-danger


*** Test Cases ***
Validate successful login
    open the browser with practice page url
    Fill the login form
    wait until it checks and display error message
    verify error message is correct

*** Keywords ***
open the browser with practice page url
    Create Webdriver    Chrome
    Go To    https://rahulshettyacademy.com/loginpagePractise/
Fill the login form
    Input Text        id: username        rahulshettyacademy 
    Input Password    id:password        123rahul
    Click Button      id:signInBtn

wait until it checks and display error message
  Wait Until Element Is Visible       ${Error_message_Login}
    
    
verify error message is correct
    ${error}=    Get Text   ${Error_message_Login}
    Should Be Equal As Strings    ${error}    Incorrect username/password.



    
       





