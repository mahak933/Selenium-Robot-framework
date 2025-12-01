*** Settings ***
Documentation   To verify Login form
Library         SeleniumLibrary
Library         Collections
Resource     ../CustomLibraries/Shop.py
Resource     ../POM/CommonVar.robot
Resource     ../POM/LandingPage.robot
Resource     ../POM/ShopPage.robot
Resource     ../POM/Checkout.robot

Test Setup      open the browser with the Mortage payment url
#Test Teardown      Close Browser Session


*** Variables ***
@{listofproducts}   Blackberry      Nokia Edge
${countryname}     ind

*** Test Cases ***

#Validate Unsuccessful Login
#    LandingPage.Fill the login form    ${username}     ${invalid_password}
#    LandingPage.wait until it checks and display error message
#    LandingPage.verify error message is correct


Validate the cart dispaly
    LandingPage.Fill the login form    ${username}     ${valid_password}
    ShopPage.wait until it checks and display error message
    ShopPage.verify cart titles on the shop page
    add item to cart and checkout      @{listofproducts}
    Checkout.Verify items in the Checkout Page and proceed
    Checkout.Enter the country and terms      ${countryname}
    Checkout.Purchase the product and confirm the purchase


#   ShopPage.Select the cart      Samsung Note 8


#Select the form and navigate to child window
#    LandingPage.Fill the Login detail and select the user opt











