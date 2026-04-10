*** Settings ***
Library           SeleniumLibrary

*** Variables ***
${CHROME_BINARY}         C:/Users/view/Documents/practice_testing/chrome-win64/chrome.exe
${CHROME_DRIVER_PATH}    C:/Users/view/Documents/practice_testing/chromedriver-win64/chromedriver.exe
${URL}                   https://the-internet.herokuapp.com/login
${USERNAME}              tomsmith
${PASSWORD}              SuperSecretPassword!

*** Test Cases ***
Login Successfully
    Open Browser
    Input Username
    Input Password
    Click Login Button
    Verify Login Success
    Click Logout Button
    [Teardown]    Close Browser

*** Keywords ***
Open Browser
    ${service}=    Evaluate    sys.modules['selenium.webdriver.chrome.service'].Service(executable_path=r'${CHROME_DRIVER_PATH}')    sys, selenium.webdriver.chrome.service
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    ${options.binary_location}=    Set Variable    ${CHROME_BINARY}
    
    Create Webdriver    Chrome    options=${options}    service=${service}
    Go To    ${URL}
    Maximize Browser Window

Input Username
    Input Text    id:username    ${USERNAME}

Input Password
    Input Text    id:password    ${PASSWORD}

Click Login Button
    Click Button    css:button[type="submit"]

Verify Login Success
    Wait Until Page Contains    You logged into a secure area!    10s
    Element Should Contain    id:flash    You logged into a secure area!

Click Logout Button
    Click Link    xpath://a[contains(@href, '/logout')]