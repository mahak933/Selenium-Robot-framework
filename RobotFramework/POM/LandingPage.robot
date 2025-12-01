*** Settings ***
Documentation    All the page objects and keywords of landing page
Library          SeleniumLibrary
Resource        CommonVar.robot

*** Variables ***
${Error_message_locator}        css:.alert-danger



*** Keywords ***


wait until it checks and display error message
    wait until element is passed in locator page    ${Error_message_locator}


Fill the login form
    [Arguments]      ${username}     ${password}
    Input Text        id:username    ${username}
    Input Password    id:password    ${password}
    Click Button      signInBtn


verify error message is correct
    ${result}   Get Text    ${Error_message_locator}
    Should Be Equal As Strings    ${result}       Incorrect username/password.
    Element Text Should Be     ${Error_message_locator}      Incorrect username/password.



Fill the Login detail and select the user opt
    Input Text         id:username     rahulshettyacademy
    Input Password     id:password     learning
    Click Element      css:input[value='user']
    Wait Until Element Is Visible    css:.modal-body
    Click Button     id:okayBtn
    Wait Until Element Is Not Visible    css:.modal-body
    Sleep    2s
    Select From List By Value     css:select.form-control       teach
    Select Checkbox    terms
    Checkbox Should Be Selected    terms