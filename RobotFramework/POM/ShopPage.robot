*** Settings ***
Documentation        All the page objects and keywords of landing page
Library         SeleniumLibrary
Resource        CommonVar.robot


*** Variables ***
${load_page}          css:.nav-link


*** Keywords ***

wait until it checks and display error message
    wait until element is passed in locator page    ${load_page}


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
