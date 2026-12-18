# Csoport: 24
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: Data Validity Criteria Tests

  Scenario: Text length greater than or equal validation
    Given a new spreadsheet with a selected cell range
    When the user opens Data -> Validity and selects the Criteria tab
    And selects "Text length" from the "Allow" dropdown
    And checks "Show error message when invalid values are entered" in the Error Alert tab and enters error messages and clicks OK
    Then the Validity dialog is closed
    When the user inputs 15 letters in the range and presses Enter
    Then no message dialog appears
    When the user inputs 10 letters in the range and presses Enter
    Then no message dialog appears
    When the user inputs 9 letters in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the text input in step 6 is not accepted
    When the user inputs a blank space in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the text input in step 8 is not accepted

  Scenario: Time validation
    Given a new spreadsheet with a selected cell range
    When the user opens Data -> Validity and selects the Criteria tab
    And selects "Time" from the "Allow" dropdown
    And checks "Show error message when invalid values are entered" in the Error Alert tab and enters error messages and clicks OK
    Then the Validity dialog is closed
    When the user inputs "27:00" in the range and presses Enter
    Then no message dialog appears
    When the user inputs "21:00" in the range and presses Enter
    Then no message dialog appears
    When the user inputs 1.125 in the range and presses Enter
    Then no message dialog appears
    When the user inputs 0.875 in the range and presses Enter
    Then no message dialog appears
    When the user inputs "03:00:01" in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the time input in step 8 is not accepted
    When the user inputs "20:59:59" in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the time input in step 10 is not accepted
    When the user inputs 1.126 in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the number input in step 12 is not accepted
    When the user inputs 0.874 in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the number input in step 14 is not accepted
    When the user inputs letters in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the letters input in step 16 is not accepted
    When the user inputs 24:00 in the range and presses Enter
    Then no message dialog appears
    When the user inputs 12:00 in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the time input in step 19 is not accepted

  Scenario: Date greater than validation
    Given a new spreadsheet with a selected cell range
    When the user opens Data -> Validity and selects the Criteria tab
    And selects "Date" from the "Allow" dropdown
    And checks "Show error message when invalid values are entered" in the Error Alert tab and enters error messages and clicks OK
    Then the Validity dialog is closed
    When the user inputs "02/01/08" in the range and presses Enter
    Then no message dialog appears
    When the user inputs "01/02/08" in the range and presses Enter
    Then no message dialog appears
    When the user inputs "01/01/08" in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the date input in step 6 is not accepted
    When the user inputs "12/31/07" in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the date input in step 8 is not accepted

  Scenario: Decimal equal validation
    Given a new spreadsheet with a selected cell range
    When the user opens Data -> Validity and selects the Criteria tab
    And selects "Decimal" from the "Allow" dropdown
    And checks "Show error message when invalid values are entered" in the Error Alert tab and enters error messages and clicks OK
    Then the Validity dialog is closed
    When the user inputs 0.33333333 in the range and presses Enter
    Then no message dialog appears
    When the user inputs "=1/3" in the range and presses Enter
    Then no message dialog appears
    When the user inputs 0.3 in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the number input in step 6 is not accepted
    When the user inputs 0.333333333 in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the number input in step 8 is not accepted
    When the user inputs letters in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the letters input in step 10 is not accepted

  Scenario: Date not between validation
    Given a new spreadsheet with a selected cell range
    When the user opens Data -> Validity and selects the Criteria tab
    And selects "Date" from the "Allow" dropdown
    And checks "Show error message when invalid values are entered" in the Error Alert tab and enters error messages and clicks OK
    Then the Validity dialog is closed
    When the user inputs "12/31/07" in the range and presses Enter
    Then no message dialog appears
    When the user inputs "03/02/08" in the range and presses Enter
    Then no message dialog appears
    When the user inputs "01/01/08" in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the date input in step 6 is not accepted
    When the user inputs "03/01/08" in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the date input in step 8 is not accepted
    When the user inputs "01/02/08" in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the date input in step 10 is not accepted
    When the user inputs "02/29/08" in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the date input in step 12 is not accepted
    When the user inputs some letters in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the text input in step 14 is not accepted
    When the user inputs a number between 39448 and 39508 inclusive in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the number input in step 16 is not accepted

  Scenario: Whole numbers less than or equal validation
    Given a new spreadsheet with a selected cell range
    When the user opens Data -> Validity and selects the Criteria tab
    And selects "Whole Numbers" from the "Allow" dropdown
    And checks "Show error message when invalid values are entered" in the Error Alert tab and enters error messages and clicks OK
    Then the Validity dialog is closed
    When the user inputs 99 in the range and presses Enter
    Then no message dialog appears
    When the user inputs 100 in the range and presses Enter
    Then no message dialog appears
    When the user inputs 101 in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the number input in step 6 is not accepted
    When the user inputs 45.5 in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the number input in step 8 is not accepted
    When the user inputs letters in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the letters input in step 10 is not accepted
