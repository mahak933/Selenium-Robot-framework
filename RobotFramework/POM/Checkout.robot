*** Settings ***
Documentation    All the page objects and keywords of landing page
Library          SeleniumLibrary
Resource        CommonVar.robot

*** Variables ***
${load_page}          css:.nav-link



*** Keywords ***

Verify items in the Checkout Page and proceed
        Click Element    css:.btn-success



#Confirmation after checkout

Enter the country and terms
    [Arguments]       ${countryname}
    Input Text         country        ${countryname}
    wait until element is passed in locator page        xpath://a[text()='${countryname}']
    Click Element    xpath://a[text()='${countryname}']
    Click Element    css:.checkbox label


Purchase the product and confirm the purchase
    Click Button    css:.btn-success
    Page Should Contain    Success!