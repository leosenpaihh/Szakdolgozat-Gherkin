# Csoport: 24
# Feltetel: hasonlo_utasitassal_r3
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
    And the user navigates to Data > Validity > Criteria tab
    And the user selects the "Error Alert" tab
    And the user enables "Show error message when invalid values are entered"
    And the user enters an error message and clicks OK

  Scenario Outline: Validate data entry constraints
    Given "Allow" is set to "<criteria_type>"
    When the user inputs "<input_value>" in the range
    And the user presses "Enter"
    Then the system should display "<expected_result>"

    Examples:
      | criteria_type | input_value | expected_result |
      | Text length   | 15          | No message dialog |
      | Text length   | 10          | No message dialog |
      | Text length   | 9           | A stop message dialog appears |
      | Text length   |             | A stop message dialog appears |
      | Time          | 27:00       | No message dialog |
      | Time          | 21:00       | No message dialog |
      | Time          | 03:00:01    | A stop message dialog appears |
      | Time          | 24:00       | No message dialog |
      | Date          | 02/01/08    | No message dialog |
      | Date          | 01/01/08    | A stop message dialog appears |
      | Decimal       | 0.33333333  | No message dialog |
      | Decimal       | =1/3        | No message dialog |
      | Decimal       | 0.3         | A stop message dialog appears |
      | Whole Numbers | 99          | No message dialog |
      | Whole Numbers | 101         | A stop message dialog appears |
      | Whole Numbers | 45.5        | A stop message dialog appears |
