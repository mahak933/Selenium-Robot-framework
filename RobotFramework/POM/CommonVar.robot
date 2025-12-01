*** Settings ***
Documentation
Library     SeleniumLibrary
Library     OperatingSystem


*** Variables ***
${url}          https://rahulshettyacademy.com/loginpagePractise/
${username}         rahulshettyacademy
${valid_password}   learning

${invalid_username}     Mahakbansal
${invalid_password}     1234

${load_page}                   css:.nav-link
${Error_message_locator}       css:.alert-danger


*** Keywords ***

open the browser with the Mortage payment url
    Create Webdriver    Chrome
    Go To     ${url}

Close Browser Session
    Close Browser


wait until element is passed in locator page
        [Arguments]     ${locator}
        Wait Until Element Is Visible      ${locator}
