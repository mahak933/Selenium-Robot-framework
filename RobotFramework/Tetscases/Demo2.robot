*** Settings ***
Documentation   To verify Login form
Library          SeleniumLibrary
Library          Collections
Library    Collections
Resource         resource.robot

Test Setup       open the browser with the Mortage payment url
#Test Teardown    Close Browser Session




*** Test Cases ***

#Validate Unsuccessful Login
#        Fill the login form    ${invalid_username}      ${invalid_password}
#        wait until element is visible on the page       ${Error_message_locator}
#        Sleep    5s
#        verify error message is correct

#Validate the cart dispaly
#    Fill the login form    ${username}     ${valid_password}
#    wait until element is visible on the page      ${load_page}
#    verify cart titles on the shop page
#    Select the cart      Samsung Note 8
#    sleep  10s


Select the form and navigate to child window
    Fill the Login detail and select the user opt







*** Keywords ***

Fill the login form
    [Arguments]      ${username}     ${password}
    Input Text        id:username    ${username}
    Input Password    id:password    ${password}
    Click Button      signInBtn

wait until element is visible on the page
    [Arguments]     ${elememt}
    Wait Until Element Is Visible    ${elememt}

verify error message is correct
    ${result}   Get Text    ${Error_message_locator}
    Should Be Equal As Strings    ${result}       Incorrect username/password.
    Element Text Should Be     ${Error_message_locator}      Incorrect username/password.

verify cart titles on the shop page
    @{expected_list}=   Create List       iphone X      Samsung Note 8      Nokia Edge    Blackberry
    ${elements}=    Get WebElements    css:.card-title
    @{actual_list}=     Create List
    FOR    ${element}    IN    @{elements}
        Log    ${element.text}
        Append To List      ${actual_list}     ${element.text}

    END
    Lists Should Be Equal     ${expected_list}     ${actual_list}


Select the cart
    [Arguments]   ${cardname}
    ${elements}=    Get WebElements    css:.card-title
    ${index}=   Set Variable    1
    FOR    ${element}    IN    @{elements}
        Exit For Loop If   '${cardname}' == '${element.text}'
        ${index}=  Evaluate  ${index}+1

    END
    Click Button    xpath:(//*[@class='card-footer'])[${index}]/button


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
