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

    # Child Page Keywords
Navigate To Child Page
    Click Element    xpath=//*[@data-testid="Child-Page"]

Add New Child Data
    [Arguments]    ${firstname}    ${lastname}    ${birthdate}    ${gender}
    Click Element    xpath=//*[@data-testid="B-AddChild"]
    Input Text       xpath=//*[@data-testid="firstName-Child"]    ${firstname}
    Input Text       xpath=//*[@data-testid="lastName-Child"]     ${lastname}
    Input Text       xpath=//*[@data-testid="birthDate-Child"]    ${birthdate}
    Select From List By Label    xpath=//*[@data-testid="gender-Child"]    ${gender}
    Choose File      xpath=//*[@data-testid="image-Child"]    ${CHILD IMAGE}
    Click Button     xpath=//*[@data-testid="submit-button"]

Add New Child Data Without Gender
    [Arguments]    ${firstname}    ${lastname}    ${birthdate}    ${gender}
    Click Element    xpath=//*[@data-testid="B-AddChild"]
    Input Text       xpath=//*[@data-testid="firstName-Child"]    ${firstname}
    Input Text       xpath=//*[@data-testid="lastName-Child"]     ${lastname}
    Input Text       xpath=//*[@data-testid="birthDate-Child"]    ${birthdate}
    Choose File      xpath=//*[@data-testid="image-Child"]    ${CHILD IMAGE}
    Click Button     xpath=//*[@data-testid="submit-button"]

Add New Child Data Without Image
    [Arguments]    ${firstname}    ${lastname}    ${birthdate}    ${gender}
    Click Element    xpath=//*[@data-testid="B-AddChild"]
    Input Text       xpath=//*[@data-testid="firstName-Child"]    ${firstname}
    Input Text       xpath=//*[@data-testid="lastName-Child"]     ${lastname}
    Input Text       xpath=//*[@data-testid="birthDate-Child"]    ${birthdate}
    Select From List By Label    xpath=//*[@data-testid="gender-Child"]    ${gender}
    Click Button     xpath=//*[@data-testid="submit-button"]

Edit Child Data
    [Arguments]    ${child_id}    ${firstname}    ${lastname}    
    Click Element    xpath=//*[@data-testid="edit-Child-${child_id}"]
    Clear Element Text    xpath=//*[@data-testid="E_firstName-Child"]
    Input Text       xpath=//*[@data-testid="E_firstName-Child"]    ${firstname}
    Clear Element Text    xpath=//*[@data-testid="E_lastName-Child"]
    Input Text       xpath=//*[@data-testid="E_lastName-Child"]     ${lastname}
    Choose File      xpath=//*[@data-testid="E_image-Child"]    ${CHILD IMAGE}
    Click Button     xpath=//*[@data-testid="E_Submit-button"]

Delete Child Data
    [Arguments]    ${child_id}
    Click Element    xpath=//*[@data-testid="delete-Child-${child_id}"]
    Wait Until Element Is Visible    xpath=//*[@data-testid="delete-confirm-button"]    10s
    Scroll Element Into View   xpath=//*[@data-testid="delete-confirm-button"]
    Click Element    xpath=//*[@data-testid="delete-confirm-button"]

Verify Child Added Successfully
    Wait Until Page Contains    เพิ่มข้อมูลเด็กสำเร็จ!    timeout=15s
    Capture Page Screenshot    ../reports/screenshot_เพิ่มเด็ก.png

Verify Child Not Added
    Page Should Contain    กรุณากรอกชื่อ
    Capture Page Screenshot    ../reports/screenshot_เพิ่มเด็กไม่สำเร็จไม่ใส่ชื่อ.png

Verify Child Not Added gender
    Page Should Contain    กรุณาเลือกเพศ
    Capture Page Screenshot    ../reports/screenshot_เพิ่มเด็กไม่สำเร็จไม่เลือกเพศ.png

Verify Child Not Added image
    Capture Page Screenshot    ../reports/screenshot_เพิ่มเด็กไม่สำเร็จไม่อัพโหลดรูปภาพ.png    

Verify Child Edited Successfully
    Wait Until Page Contains    อัปเดตข้อมูลเด็กสำเร็จ!   
    Capture Page Screenshot    ../reports/screenshot_แก้ไขเด็ก.png

Verify Child Deleted Successfully
    Wait Until Page Contains    ลบข้อมูลสำเร็จ
    Capture Page Screenshot    ../reports/screenshot_ลบเด็ก.png