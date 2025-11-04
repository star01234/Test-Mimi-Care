*** Keywords ***
Login To Application
    [Arguments]    ${username}    ${password}
    Open Browser    ${LOGIN_URL}    ${Browser}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}
    Input Text    xpath=//*[@id="SI-01"]    ${username}
    Input Text    xpath=//*[@id="SI-02"]    ${password}
    Click Button    xpath=//*[@id="root"]/div/main/div/div/div[1]/form/button
    Wait Until Page Contains    MiMiCare

# Developer Page Keywords
Navigate To Developer Page
    Click Element    xpath=//*[@data-testid="Develoment-page"]
    Wait Until Page Contains    ประเมินพัฒนาการ    5s

Select Child
    Mouse Over    xpath=${dropdown-child}
    Wait Until Element Is Visible    xpath=${namedropdown-child}    5s
    Click Element    xpath=${namedropdown-child}

Select Age
    Mouse Over    xpath=//div[contains(text(),"แรกเกิด - 1 เดือน")]
    Click Element    xpath=//div[contains(text(),"แรกเกิด - 1 เดือน")]

Select Age2
    Click Element    xpath=//div[contains(text(),"2 - 4 เดือน")]
    Wait Until Element Is Visible    xpath=//h2[contains(text(),"พัฒนาการของเด็กช่วงอายุ 2 - 4 เดือน")]    5s

Successful developmental 
    Click Button    xpath=${can do button}
    Element Text Should Be    xpath=${section}    ข้อ 2 / 5    5s
    click Button    xpath=${can do button}
    Element Text Should Be    xpath=${section}    ข้อ 3 / 5    5s
    click Button    xpath=${can do button}
    Element Text Should Be    xpath=${section}    ข้อ 4 / 5    5s
    click Button    xpath=${can do button}        
    Element Text Should Be    xpath=${section}    ข้อ 5 / 5    
    
Verify successful developmental assessment
    Wait Until Page Contains    บันทึกข้อมูลสำเร็จ    5s
    Capture Page Screenshot    ../reports_developer/developer_pass.png



