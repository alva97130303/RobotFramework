#allure generate --single-file output/allure
#allure serve output/allure
*** Settings ***
Library    Browser
Library    String
Suite Setup    Suite Setup 
Test Setup    Test Setup
Test Teardown    Close Context
Suite Teardown    Close Browser
Task Timeout    30s

*** Test Cases ***
Add One ToDos And Check Items
    Input Text Into ToDo    Todo-1
    Verify Element Text Should Display Correctly    .todo-count    1 item left!

Add ToDo And Mark Same ToDo
    [Tags]
    ...    allure.label.owner:Max
    ...    allure.label.severity:critical
    Input Text Into ToDo    Todo-1
    sleep    10s
    Click    //label[text()='Todo-1']/..//input
    Verify Element Text Should Display Correctly    .todo-count    0 items left!

*** Keywords ***
Suite Setup 
    New Browser    browser=chromium    headless=False

Test Setup
    New Context    viewport={'width': 800, 'height': 800}
    New Page    https://todomvc.com/examples/react/dist/
    Wait For Load State    domcontentloaded    20s

Input Text Into ToDo
    [Arguments]    ${text}
    Fill Text   .new-todo    ${text}
    Press Keys    .new-todo    Enter

Verify Element Text Should Display Correctly
    [Documentation]    Verify element text should display expect
    [Arguments]    ${element}    ${text}
    Get Text    ${element}    ==    ${text}