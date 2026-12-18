# Csoport: 154
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html

Feature: Chart and Data Validity Test Cases

  Scenario: AOOTest-632 Chart Create AllType Default2
    Given This test case is used to track create all type chart in Writer
    When Create all Type chart in Writer Variable using default
    Then The chart is created successfully

  Scenario: AOOTest-384 Data Validity Criteria Date not between
    Given New a sc , select a cell range  and click menu 'Data -) Validity', select Criteria tab
    When select 'Date' from 'Allow'
    And select 'Error Alert'  tab,check 'Show error message when invalid values are entered',input  some messages in 'Error message' ,click ok
    Then Validity dialog is closed
    When Input '12/31/07' in the range,press 'Enter'
    Then No message dialog
    When Input '03/02/08' in the range,press 'Enter'
    Then No message dialog
    When Input '01/01/08' in the range,press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 6 is not accepted
    When Input '03/01/08' in the range,press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 8 is not accepted
    When Input '01/02/08' in the range,press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 10 is not accepted
    When Input '02/29/08' in the range,press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 12 is not accepted
    When Input some letters in the range,press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The text you input in step 14 is not accepted
    When Input number between 39448 and 39508 (included) in the range,press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The number you input in step 16 is not accepted
