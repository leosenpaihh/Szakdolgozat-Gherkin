# Csoport: 24
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: Data Validity Criteria Validation

  Background:
    Given a new spreadsheet
    And a cell range is selected
    And the menu "Data - Validity" is accessed
    And the "Criteria" tab is selected

  Scenario: Text length greater than or equal validation
    When "Text length" is selected from "Allow"
    And "Error Alert" tab is selected, "Show error message when invalid values are entered" is checked, an error message is entered, and "OK" is clicked
    Then the "Validity" dialog is closed
    When 15 letters are input in the range and "Enter" is pressed
    Then no message dialog appears
    When 10 letters are input in the range and "Enter" is pressed
    Then no message dialog appears
    When 9 letters are input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When a blank is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted

  Scenario: Time validation
    When "Time" is selected from "Allow"
    And "Error Alert" tab is selected, "Show error message when invalid values are entered" is checked, an error message is entered, and "OK" is clicked
    Then the "Validity" dialog is closed
    When "27:00" is input in the range and "Enter" is pressed
    Then no message dialog appears
    When "21:00" is input in the range and "Enter" is pressed
    Then no message dialog appears
    When 1.125 is input in the range and "Enter" is pressed
    Then no message dialog appears
    When 0.875 is input in the range and "Enter" is pressed
    Then no message dialog appears
    When "03:00:01" is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When "20:59:59" is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When 1.126 is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When 0.874 is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When letters are input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When "24:00" is input in the range and "Enter" is pressed
    Then no message dialog appears
    When "12:00" is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted

  Scenario: Date greater than validation
    When "Date" is selected from "Allow"
    And "Error Alert" tab is selected, "Show error message when invalid values are entered" is checked, an error message is entered, and "OK" is clicked
    Then the "Validity" dialog is closed
    When "02/01/08" is input in the range and "Enter" is pressed
    Then no message dialog appears
    When "01/02/08" is input in the range and "Enter" is pressed
    Then no message dialog appears
    When "01/01/08" is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When "12/31/07" is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted

  Scenario: Decimal equal validation
    When "Decimal" is selected from "Allow"
    And "Error Alert" tab is selected, "Show error message when invalid values are entered" is checked, an error message is entered, and "OK" is clicked
    Then the "Validity" dialog is closed
    When 0.33333333 is input in the range and "Enter" is pressed
    Then no message dialog appears
    When "=1/3" is input in the range and "Enter" is pressed
    Then no message dialog appears
    When 0.3 is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When 0.333333333 is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When letters are input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted

  Scenario: Date not between validation
    When "Date" is selected from "Allow"
    And "Error Alert" tab is selected, "Show error message when invalid values are entered" is checked, an error message is entered, and "OK" is clicked
    Then the "Validity" dialog is closed
    When "12/31/07" is input in the range and "Enter" is pressed
    Then no message dialog appears
    When "03/02/08" is input in the range and "Enter" is pressed
    Then no message dialog appears
    When "01/01/08" is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When "03/01/08" is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When "01/02/08" is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When "02/29/08" is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When letters are input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When a number between 39448 and 39508 is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted

  Scenario: Whole numbers less than or equal validation
    When "Whole Numbers" is selected from "Allow"
    And "Error Alert" tab is selected, "Show error message when invalid values are entered" is checked, an error message is entered, and "OK" is clicked
    Then the "Validity" dialog is closed
    When 99 is input in the range and "Enter" is pressed
    Then no message dialog appears
    When 100 is input in the range and "Enter" is pressed
    Then no message dialog appears
    When 101 is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When 45.5 is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
    When letters are input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the input from the previous step is not accepted
