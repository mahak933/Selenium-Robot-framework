*** Settings ***
Documentation   To verify Login form
Library          SeleniumLibrary
Test Teardown    Close Browser



*** Variables ***
${Error_message_locator}      css:.alert-danger



*** Test Cases ***

Validate Unsuccessful Login
        open the browser with the Mortage payment url
        Fill the login form
        wait until it checks and display error message
        Sleep    2s
        verify error message is correct


*** Keywords ***

open the browser with the Mortage payment url
    Create Webdriver    Chrome
    Go To    https://rahulshettyacademy.com/loginpagePractise/

    
Fill the login form
    Input Text         id:username      mahakbansal
    Input Password     name:password    1234
    Click Button       signInBtn

wait until it checks and display error message
    Wait Until Element Is Visible      ${Error_message_locator}

verify error message is correct
    ${result}   Get Text    ${Error_message_locator}
    Should Be Equal As Strings    ${result}      Incorrect username/password.
    Element Text Should Be        ${Error_message_locator}    Incorrect username/password.
