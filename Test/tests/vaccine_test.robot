*** Settings ***
Resource    ../resources/ManageVaccineUser/variables.robot
Resource    ../resources/ManageVaccineUser/keywords.robot
Library     SeleniumLibrary
Suite Setup    Login To Application    ${USERNAME}    ${PASSWORD}
Suite Teardown    Close Browser

*** Test Cases ***
TC 6001 - การเพิ่มข้อมูลวัคซีนสำเร็จ
    [Documentation]    การทดสอบการเพิ่มข้อมูลวัคซีนสำเร็จ    
    [Tags]    add_vaccine
    Navigate To Vaccine Page
    Select Child    
    Vaccine standards successfully recorded    ${age}    ${PLACE}    ${PHONE}
    Verify Vaccine Recorded Successfully

TC 6002 - การเพิ่มข้อมูลวัคซีนไม่สำเร็จไม่ระบุสถานที่รับวัคซีน
    [Documentation]    การทดสอบการเพิ่มข้อมูลวัคซีนไม่สำเร็จ
    [Tags]    add_vaccine_no_location
    Navigate To Vaccine Page
    Select Child2    
    Vaccine standards do not specify locations    ${age_no2}    ${PHONE}
    Verify Vaccine Not Recorded place

TC 6003 - การเพิ่มข้อมูลวัคซีนไม่สำเร็จไม่ระบุเบอร์โทร
    [Documentation]    การทดสอบการเพิ่มข้อมูลวัคซีนไม่สำเร็จ
    [Tags]    add_vaccine_no_phone
    Navigate To Vaccine Page
    Select Child2   
    Vaccine standards do not specify phone numbers    ${age_no2}    ${PLACE}
    Verify Vaccine Not Recorded phone 

TC 6004 - การแก้ไขข้อมูลวัคซีนสำเร็จ
    [Documentation]    การแก้ไขข้อมูลวัคซีนสำเร็จ
    [Tags]    edit_vaccine
    Navigate To Vaccine Page
    Select Child    
    Edit Vaccine Data    ${age}
    Verify Vaccine Edited Successfully

TC 6005 - การเพิ่มข้อมูลวัคซีนเพิ่มเติมสำเร็จ
    [Documentation]    การเพิ่มข้อมูลวัคซีนเพิ่มเติมสำเร็จ
    [Tags]    add_custom_vaccine
    Navigate To Vaccine Page
    Select No Standard Vaccines    
    Select Child    
    Additional vaccines successfully recorded
    Verify Additional Vaccine Recorded Successfully

TC 6006 - การเพิ่มข้อมูลวัคซีนเพิ่มเติมไม่สำเร็จไม่ระบุชื่อวัคซีน
    [Documentation]    การเพิ่มข้อมูลวัคซีนเพิ่มเติมไม่สำเร็จไม่ระบุชื่อวัคซีน
    [Tags]    add_custom_vaccine_no_name    
    Navigate To Vaccine Page
    Select No Standard Vaccines    
    Select Child       
    Additional vaccines do not specify the vaccine name
    Verify Additional Vaccine Not Recorded name

TC 6007 - การแก้ไขข้อมูลวัคซีนเพิ่มเติมสำเร็จ
    [Documentation]    การแก้ไขข้อมูลวัคซีนเพิ่มเติมสำเร็จ                
    [Tags]    edit_custom_vaccine
    Navigate To Vaccine Page
    Select No Standard Vaccines    
    Select Child    
    Edit Additional Vaccine Data
    Verify Additional Vaccine Edited Successfully

TC 6008 - การลบข้อมูลวัคซีนเพิ่มเติมสำเร็จ
    [Documentation]    การลบข้อมูลวัคซีนเพิ่มเติมสำเร็จ        
    [Tags]    delete_custom_vaccine
    Navigate To Vaccine Page
    Select No Standard Vaccines    
    Select Child    
    Delete Additional Vaccine Data
    Verify Additional Vaccine Deleted Successfully
