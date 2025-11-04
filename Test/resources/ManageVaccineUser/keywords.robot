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

# Vaccine Page Keywords
Navigate To Vaccine Page
    Click Element    xpath=//*[@data-testid="Vaccine-Page"]
    Wait Until Page Contains    วัคซีนที่เด็กควรได้รับ

Select No Standard Vaccines   
    Wait Until Element Is Visible    xpath=${dropdown-hover}
    Mouse Over    xpath=${dropdown-hover}
    Click Element    xpath=${NoStandardVaccines}
    
Select Child
    Click Element    xpath=${dropdown-child}
    Wait Until Element Is Visible    xpath=${namedropdown-child}    5s
    Click Element    xpath=${namedropdown-child}

Select Child2
    Click Element    xpath=${dropdown-child}
    Wait Until Element Is Visible    xpath=${namedropdown-child2}    5s
    Click Element    xpath=${namedropdown-child2}

Vaccine standards successfully recorded
    [Arguments]    ${age}    ${PLACE}    ${PHONE}
    Wait Until Element Is Visible    xpath=//*[@data-testid="age-text-${age}"]
    Click Element    xpath=//*[@data-testid="save-btn-${age}"]
    Wait Until Element Is Visible    xpath=${modal-title}
    Click Element    xpath=${Nextbutton}
    Click Element    xpath=${Nextbutton}
    Input Text    xpath=${Inputplace}    ${PLACE}
    Input Text    xpath=${Inputphone}    ${PHONE}    
    Click Element    xpath=${Savebutton}
    Wait Until Page Contains    บันทึกข้อมูลสำเร็จ    5s

Vaccine standards do not specify locations
    [Arguments]    ${age}    ${PHONE}
    Wait Until Element Is Visible    xpath=//*[@data-testid="age-text-${age}"]
    Click Element    xpath=//*[@data-testid="save-btn-${age}"]
    Wait Until Element Is Visible    xpath=${modal-title}
    Click Element    xpath=${Nextbutton}
    Click Element    xpath=${Nextbutton}
    Input Text    xpath=${Inputphone}    ${PHONE}
    Click Element    xpath=${Savebutton}

Vaccine standards do not specify phone numbers
    [Arguments]    ${age}    ${PLACE}    
    Wait Until Element Is Visible    xpath=//*[@data-testid="age-text-${age}"]
    Click Element    xpath=//*[@data-testid="save-btn-${age}"]
    Wait Until Element Is Visible    xpath=${modal-title}
    Click Element    xpath=${Nextbutton}
    Click Element    xpath=${Nextbutton}
    Input Text    xpath=${Inputplace}    ${PLACE}
    Click Element    xpath=${Savebutton}

Edit Vaccine Data
    [Arguments]    ${age}    
    Wait Until Element Is Visible    xpath=//*[@data-testid="age-text-${age}"]
    Click Element    xpath=//*[@data-testid="edit-btn-${age}"]
    Wait Until Element Is Visible    xpath=${modal-title}
    Click Element    xpath=${Nextbutton}
    Input Text    xpath=${E_date2}   2025-09-24
    Click Element    xpath=${Nextbutton}
    Clear Element Text    xpath=${Inputplace}
    Input Text    xpath=${Inputplace}   โรงพยาบาลบ้านโป่ง
    Clear Element Text    xpath=${Inputphone}
    Input Text    xpath=${Inputphone}    0820633979
    Click Element    xpath=${Savebutton}

Additional vaccines successfully recorded
    Click Element    xpath=${AddVaccinationForm}
    Wait Until Element Is Visible    xpath=${modal-title-more}
    Click Element    xpath=${NextbuttonMore}
    Input Text    xpath=${custom-vaccine-name}    วัคซีนไข้หวัดใหญ่
    Input Text    xpath=${custom-vaccine-note}    มีไข้ 
    Click Element    xpath=${NextbuttonMore}
    Input Text    xpath=${E_date}    2025-09-24
    Input Text    xpath=${E_place}    รพ.นครปฐม
    Input Text    xpath=${E_phone}    0800782723
    Click Element    xpath=${SavebuttonMore}

Additional vaccines do not specify the vaccine name
    Click Element    xpath=${AddVaccinationForm}
    Wait Until Element Is Visible    xpath=${modal-title-more}
    Click Element    xpath=${NextbuttonMore}
    Input Text    xpath=${custom-vaccine-note}    มีไข้ 
    Click Element    xpath=${NextbuttonMore}
    Input Text    xpath=${E_date}    2025-09-24
    Input Text    xpath=${E_place}    รพ.นครปฐม
    Input Text    xpath=${E_phone}    0800782723
    Click Element    xpath=${SavebuttonMore}

Edit Additional Vaccine Data
    Click Element    xpath=//*[@data-testid="edit-btn-68e97d292f3275d81c2d650d"]
    Wait Until Element Is Visible    xpath=${modal-title-more-edit}
    Click Element    xpath=${NextbuttonMoreEdit}
    Clear Element Text    xpath=${custom-vaccine-name-edit}
    Input Text    xpath=${custom-vaccine-name-edit}    วัคซีนไข้หวัดใหญ่ 
    Clear Element Text    xpath=${custom-vaccine-note-edit}
    Input Text    xpath=${custom-vaccine-note-edit}    มีไข้ เล็กน้อย
    Click Element    xpath=${NextbuttonMoreEdit}
    Input Text    xpath=${E_date-edit}    2025-09-25
    Clear Element Text    xpath=${E_place-edit}
    Input Text    xpath=${E_place-edit}    โรงพยาบาลบ้านโป่ง
    Clear Element Text    xpath=${E_phone-edit}
    Input Text    xpath=${E_phone-edit}    0800782723
    Click Element    xpath=${SavebuttonMoreEdit}

Delete Additional Vaccine Data
    Click Element    xpath=//*[@data-testid="delete-btn-68e987992f3275d81c2d650e"]
    Wait Until Element Is Visible    xpath=${delete-confirm-button-edit}    10s
    Click Element    xpath=${delete-confirm-button-edit}
    
Verify Vaccine Recorded Successfully
    Wait Until Page Contains    บันทึกข้อมูลสำเร็จ    5s
    Capture Page Screenshot    ../reports_vaccine/screenshot_บันทึกวัคซีน.png

Verify Vaccine Not Recorded place
    Wait Until Page Contains    กรุณากรอกสถานที่และเบอร์โทรให้ครบ    5s
    Capture Page Screenshot    ../reports_vaccine/screenshot_ไม่ใส่สถานที่รับวัคซีน.png

Verify Vaccine Not Recorded phone
    Wait Until Page Contains    กรุณากรอกสถานที่และเบอร์โทรให้ครบ    5s
    Capture Page Screenshot    ../reports_vaccine/screenshot_ไม่ใส่เบอร์โทร.png  

Verify Vaccine Edited Successfully
    Wait Until Page Contains    แก้ไขข้อมูลสำเร็จ    5s    
    Capture Page Screenshot    ../reports_vaccine/screenshot_แก้ไขวัคซีน.png

Verify Additional Vaccine Recorded Successfully
    Wait Until Page Contains    บันทึกข้อมูลวัคซีนแบบกรอกเองสำเร็จ    5s
    Capture Page Screenshot    ../reports_vaccine/screenshot_เพิ่มวัคซีนเพิ่มเติม.png

Verify Additional Vaccine Not Recorded name
    Wait Until Page Contains    กรุณากรอกชื่อวัคซีนให้ครบถ้วน    5s
    Capture Page Screenshot    ../reports_vaccine/screenshot_ไม่ใส่ชื่อวัคซีน.png

Verify Additional Vaccine Edited Successfully
    Wait Until Page Contains    แก้ไขข้อมูลวัคซีนแบบกรอกเองสำเร็จ    5s                    
    Capture Page Screenshot    ../reports_vaccine/screenshot_แก้ไขวัคซีนเพิ่มเติม.png

Verify Additional Vaccine Deleted Successfully
    Wait Until Page Contains    ลบข้อมูลวัคซีนสำเร็จ    5s    
    Capture Page Screenshot    ../reports_vaccine/screenshot_ลบวัคซีนเพิ่มเติม.png


