*** Settings ***
Documentation   To verify Login form
Library          SeleniumLibrary
Library    String
Library    Collections
Test Setup       open the browser with the Mortage payment url
Test Teardown    Close Browser
Resource        resource.robot


*** Variables ***
${Error_message_locator}        css:.error



*** Test Cases ***

Validate Child Window Functionality
    Select the link of child window
    verify the user is switched to child window
    Grab the Email id in the child window
    Switch to parent window and enter the email






*** Keywords ***

Select the link of child window
    Click Element    css:.blinkingText
    Sleep    5s



verify the user is switched to child window
    Switch Window    NEW
    Element Text Should Be    css:h1     DOCUMENTS REQUEST


Grab the Email id in the child window
    ${text}=    Get Text     css:.red
    @{words}=   Split String    ${text}      at
    ${split_text}=  Get From List   ${words}    1
    Log    ${split_text}
    @{words_2}=   Split String    ${split_text}
    ${email}=  Get From List   ${words_2}    0
    Log    ${email}
    Set Global Variable    ${email}

Switch to parent window and enter the email
    Switch Window    MAIN
    Title Should Be    LoginPage Practise | Rahul Shetty Academy
    Sleep    5
    Input Text    id:username    ${email}

