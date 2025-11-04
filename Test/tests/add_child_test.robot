*** Settings ***
Resource    ../resources/ManageVaccineUser/variables.robot
Resource    ../resources/ManageVaccineUser/keywords.robot
Library     SeleniumLibrary
Suite Setup    Login To Application    ${USERNAME}    ${PASSWORD}
Suite Teardown    Close Browser

*** Test Cases ***
TC 5001 - การเพิ่มข้อมูลเด็กสำเร็จ
    [Documentation]    การทดสอบการเพิ่มข้อมูลเด็กสำเร็จ    
    [Tags]    add_child
    Navigate To Child Page
    Add New Child Data    ${FIRSTNAME}    ${LASTNAME}    ${BIRTHDATE}    ${GENDER}
    Verify Child Added Successfully

TC 5002 - การเพิ่มข้อมูลเด็กไม่สำเร็จ (ไม่ใส่ชื่อ)
    [Documentation]    การทดสอบการเพิ่มข้อมูลเด็กไม่สำเร็จเมื่อไม่ใส่ชื่อ
    [Tags]    add_child
    Navigate To Child Page
    Add New Child Data    ${EMPTY}    ${LASTNAME}    ${BIRTHDATE}    ${GENDER}
    Verify Child Not Added

TC 5003 - การเพิ่มข้อมูลเด็กไม่สำเร็จ (ไม่เลือกเพศ)
    [Documentation]    การทดสอบการเพิ่มข้อมูลเด็กไม่สำเร็จเมื่อไม่เลือกเพศ
    [Tags]    add_child
    Navigate To Child Page
    Add New Child Data Without Gender    ${FIRSTNAME}    ${LASTNAME}    ${BIRTHDATE}    ${EMPTY}   
    Verify Child Not Added gender

TC 5004 - การเพิ่มข้อมูลเด็กไม่สำเร็จ (โดยไม่อัพโหลดรูปภาพ)
    [Documentation]    การทดสอบการเพิ่มข้อมูลเด็กไม่สำเร็จเมื่อไม่อัพโหลดรูปภาพ
    [Tags]    add_child
    Navigate To Child Page
    Add New Child Data Without Image    มนทกานต์    คงดี    ${BIRTHDATE}    ${GENDER}
    Verify Child Not Added image

TC 5005 - การแก้ไขข้อมูลเด็กสำเร็จ
    [Documentation]    การทดสอบการแก้ไขข้อมูลเด็กสำเร็จ
    [Tags]    edit_child
    Navigate To Child Page
    Edit Child Data    ${CHILD_ID}    ปรินทร์    ศรีษาวรรณ์    
    Verify Child Edited Successfully

TC 5006 - การลบข้อมูลเด็กสำเร็จ
    [Documentation]    การทดสอบการลบข้อมูลเด็กสำเร็จ    
    [Tags]    delete_child
    Navigate To Child Page        
    Delete Child Data    ${D_child ID}
    Verify Child Deleted Successfully