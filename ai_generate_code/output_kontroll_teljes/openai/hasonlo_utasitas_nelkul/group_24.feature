# Csoport: 24
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: Data Validity Criteria Testing

  Background:
    Given a user has selected a cell range and clicked the menu 'Data -) Validity', selected Criteria tab

  Scenario: Text length greater than or equal to 10
    When the user selects 'Text length' from 'Allow'
    And selects 'Error Alert' tab, checks 'Show error message when invalid values are entered', inputs some messages in 'Error message', clicks ok
    Then the validity dialog is closed
    When the user inputs '15 letters' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '10 letters' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '9 letters' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the text input in the previous step is not accepted
    When the user inputs a blank in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the text input in the previous step is not accepted

  Scenario: Time validity criteria
    When the user selects 'Time' from 'Allow'
    And selects 'Error Alert' tab, checks 'Show error message when invalid values are entered', inputs some messages in 'Error message', clicks ok
    Then the validity dialog is closed
    When the user inputs '27:00' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '21:00' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '1.125' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '0.875' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '03:00:01' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the time input in the previous step is not accepted
    When the user inputs '20:59:59' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the time input in the previous step is not accepted
    When the user inputs '1.126' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the number input in the previous step is not accepted
    When the user inputs '0.874' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the number input in the previous step is not accepted
    When the user inputs letters in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the letters input in the previous step are not accepted
    When the user inputs '24:00' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '12:00' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the time input in the previous step is not accepted

  Scenario: Date greater than criteria
    When the user selects 'Date' from 'Allow'
    And selects 'Error Alert' tab, checks 'Show error message when invalid values are entered', inputs some messages in 'Error message', clicks ok
    Then the validity dialog is closed
    When the user inputs '02/01/08' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '01/02/08' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '01/01/08' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the date input in the previous step is not accepted
    When the user inputs '12/31/07' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the date input in the previous step is not accepted

  Scenario: Decimal values equal to criteria
    When the user selects 'Decimal' from 'Allow'
    And selects 'Error Alert' tab, checks 'Show error message when invalid values are entered', inputs some messages in 'Error message', clicks ok
    Then the validity dialog is closed
    When the user inputs '0.33333333' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '=1/3' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '0.3' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the number input in the previous step is not accepted
    When the user inputs '0.333333333' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the number input in the previous step is not accepted
    When the user inputs letters in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the letters input in the previous step are not accepted

  Scenario: Date not between criteria
    When the user selects 'Date' from 'Allow'
    And selects 'Error Alert' tab, checks 'Show error message when invalid values are entered', inputs some messages in 'Error message', clicks ok
    Then the validity dialog is closed
    When the user inputs '12/31/07' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '03/02/08' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '01/01/08' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the date input in the previous step is not accepted
    When the user inputs '03/01/08' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the date input in the previous step is not accepted
    When the user inputs '01/02/08' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the date input in the previous step is not accepted
    When the user inputs '02/29/08' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the date input in the previous step is not accepted
    When the user inputs some letters in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the text input in the previous step is not accepted
    When the user inputs a number between 39448 and 39508 in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the number input in the previous step is not accepted

  Scenario: Whole numbers less than or equal to criteria
    When the user selects 'Whole Numbers' from 'Allow'
    And selects 'Error Alert' tab, checks 'Show error message when invalid values are entered', inputs some messages in 'Error message', clicks ok
    Then the validity dialog is closed
    When the user inputs '99' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '100' in the range and presses 'Enter'
    Then there is no message dialog
    When the user inputs '101' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the number input in the previous step is not accepted
    When the user inputs '45.5' in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the number input in the previous step is not accepted
    When the user inputs letters in the range and presses 'Enter'
    Then a stop message dialog appears
    When the user presses 'Enter'
    Then the letters input in the previous step are not accepted
