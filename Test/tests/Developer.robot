*** Settings ***
Resource    ../resources/ManageDevUser/variables.robot
Resource    ../resources/ManageDevUser/keywords.robot
Library     SeleniumLibrary
Suite Setup    Login To Application    ${USERNAME}    ${PASSWORD}
Suite Teardown    Close Browser

*** Test Cases ***
TC 6001 - การประเมินพัฒนาการเด็กสำเร็จ (ช่วงอายุแรกเกิด - 1 เดือน)
    [Documentation]    การทดสอบการประเมินพัฒนาการเด็กสำเร็จ (ช่วงอายุแรกเกิด - 1 เดือน)    
    [Tags]    developer
    Navigate To Developer Page
    Select Child
    Select Age
    Successful developmental 
    Verify successful developmental assessment