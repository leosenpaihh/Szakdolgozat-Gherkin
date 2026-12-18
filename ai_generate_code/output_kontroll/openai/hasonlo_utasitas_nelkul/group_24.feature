# Csoport: 24
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: Data Validity Testing

  Background:
    Given a new spreadsheet
  
  Scenario: Text length criteria validation
    When I select a cell range and click menu 'Data -) Validity', select Criteria tab
    And I select 'Text length' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok
    Then the validity dialog is closed
    When I input 15 letters in the range, press 'Enter'
    Then there is no message dialog
    When I input 10 letters in the range, press 'Enter'
    Then there is no message dialog
    When I input 9 letters in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the text you input in the previous step is not accepted
    When I input ' ' (a blank) in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the text you input in the previous step is not accepted

  Scenario: Time criteria validation
    When I select a cell range and click menu 'Data -) Validity', select Criteria tab
    And I select 'Time' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok
    Then the validity dialog is closed
    When I input '27:00' in the range, press 'Enter'
    Then there is no message dialog
    When I input '21:00' in the range, press 'Enter'
    Then there is no message dialog
    When I input 1.125 in the range, press 'Enter'
    Then there is no message dialog
    When I input 0.875 in the range, press 'Enter'
    Then there is no message dialog
    When I input '03:00:01' in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the time you input in the previous step is not accepted
    When I input '20:59:59' in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the time you input in the previous step is not accepted
    When I input 1.126 in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number you input in the previous step is not accepted
    When I input 0.874 in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number you input in the previous step is not accepted
    When I input letters in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the letters you input in the previous step are not accepted
    When I input 24:00 in the range, press 'Enter'
    Then there is no message dialog
    When I input 12:00 in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the time you input in the previous step is not accepted

  Scenario: Date greater than criteria validation
    When I select a cell range and click menu 'Data -) Validity', select Criteria tab
    And I select 'Date' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok
    Then the validity dialog is closed
    When I input '02/01/08' in the range, press 'Enter'
    Then there is no message dialog
    When I input '01/02/08' in the range, press 'Enter'
    Then there is no message dialog
    When I input '01/01/08' in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the date you input in the previous step is not accepted
    When I input '12/31/07' in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the date you input in the previous step is not accepted

  Scenario: Decimal equal criteria validation
    When I select a cell range and click menu 'Data -) Validity', select Criteria tab
    And I select 'Decimal' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok
    Then the validity dialog is closed
    When I input 0.33333333 in the range, press 'Enter'
    Then there is no message dialog
    When I input '=1/3' in the range, press 'Enter'
    Then there is no message dialog
    When I input 0.3 in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number you input in the previous step is not accepted
    When I input 0.333333333 in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number you input in the previous step is not accepted
    When I input letters in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the letters you input in the previous step are not accepted

  Scenario: Date not between criteria validation
    When I select a cell range and click menu 'Data -) Validity', select Criteria tab
    And I select 'Date' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok
    Then the validity dialog is closed
    When I input '12/31/07' in the range, press 'Enter'
    Then there is no message dialog
    When I input '03/02/08' in the range, press 'Enter'
    Then there is no message dialog
    When I input '01/01/08' in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the date you input in the previous step is not accepted
    When I input '03/01/08' in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the date you input in the previous step is not accepted
    When I input '01/02/08' in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the date you input in the previous step is not accepted
    When I input '02/29/08' in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the date you input in the previous step is not accepted
    When I input some letters in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the text you input in the previous step is not accepted
    When I input number between 39448 and 39508 (included) in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number you input in the previous step is not accepted

  Scenario: Whole numbers less than or equal criteria validation
    When I select a cell range and click menu 'Data -) Validity', select Criteria tab
    And I select 'Whole Numbers' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok
    Then the validity dialog is closed
    When I input 99 in the range, press 'Enter'
    Then there is no message dialog
    When I input 100 in the range, press 'Enter'
    Then there is no message dialog
    When I input 101 in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number you input in the previous step is not accepted
    When I input 45.5 in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number you input in the previous step is not accepted
    When I input letters in the range, press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the letters you input in the previous step are not accepted
