# Csoport: 24
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: Data Validity Criteria Testing

  Background:
    Given a new spreadsheet is open
    And a cell range is selected
    And the menu 'Data -) Validity' is clicked
    And the Criteria tab is selected
    And the 'Error Alert' tab is selected
    And 'Show error message when invalid values are entered' is checked
    And an error message is input and OK is clicked
    And the validity dialog is closed

  Scenario Outline: Test validity criteria 
    When "<input_value>" is input in the range
    And "press 'Enter'" is executed
    Then "<expected_result>" is displayed

    Examples:
      | input_value               | expected_result                                      |
      | '15 letters'             | 'No message dialog'                                 |
      | '10 letters'             | 'No message dialog'                                 |
      | '9 letters'              | 'A stop message dialog appears'                     |
      | 'blank'                  | 'A stop message dialog appears'                     |
      | '27:00'                  | 'No message dialog'                                 |
      | '21:00'                  | 'No message dialog'                                 |
      | '1.125'                  | 'No message dialog'                                 |
      | '0.875'                  | 'No message dialog'                                 |
      | '03:00:01'               | 'A stop message dialog appears'                     |
      | '20:59:59'               | 'A stop message dialog appears'                     |
      | '1.126'                  | 'A stop message dialog appears'                     |
      | '0.874'                  | 'A stop message dialog appears'                     |
      | 'letters'                | 'A stop message dialog appears'                     |
      | '02/01/08'               | 'No message dialog'                                 |
      | '01/02/08'               | 'No message dialog'                                 |
      | '01/01/08'               | 'A stop message dialog appears'                     |
      | '12/31/07'               | 'A stop message dialog appears'                     |
      | '12/31/07'               | 'No message dialog'                                 |
      | '03/02/08'               | 'No message dialog'                                 |
      | '01/01/08'               | 'A stop message dialog appears'                     |
      | '03/01/08'               | 'A stop message dialog appears'                     |
      | '01/02/08'               | 'A stop message dialog appears'                     |
      | '02/29/08'               | 'A stop message dialog appears'                     |
      | 'letters'                | 'A stop message dialog appears'                     |
      | 'number between 39448 & 39508' | 'A stop message dialog appears'            |
      | '99'                     | 'No message dialog'                                 |
      | '100'                    | 'No message dialog'                                 |
      | '101'                    | 'A stop message dialog appears'                     |
      | '45.5'                   | 'A stop message dialog appears'                     |
      | 'letters'                | 'A stop message dialog appears'                     |
