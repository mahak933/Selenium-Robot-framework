*** Settings ***
Documentation   To verify Login form
Library          SeleniumLibrary
Library         DataDriver      file=Resources/data.csv       encoding=utf_8        dialect=unix
Test Teardown    Close Browser

Test Template    Validate Unsuccessful Login

*** Variables ***
${Error_message_locator}        css:.alert-danger


*** Test Cases ***
Login with user ${username} and password ${password}


*** Keywords ***

Validate Unsuccessful Login
        [Arguments]      ${username}    ${password}
        open the browser with the Mortage payment url
        Fill the login form      ${username}     ${password}
        wait until it checks and display error message
        verify error message is correct


open the browser with the Mortage payment url
    Create Webdriver    Chrome
    Go To    https://rahulshettyacademy.com/loginpagePractise/


Fill the login form
    [Arguments]      ${username}     ${password}
    Input Text        id:username    ${username}
    Input Password    id:password    ${password}
    Click Button      signInBtn

wait until it checks and display error message
    Wait Until Element Is Visible      ${Error_message_locator}

verify error message is correct
    ${result}   Get Text    ${Error_message_locator}
    Should Be Equal As Strings    ${result}      Incorrect username/password.
    Element Text Should Be        ${Error_message_locator}    Incorrect username/password.
