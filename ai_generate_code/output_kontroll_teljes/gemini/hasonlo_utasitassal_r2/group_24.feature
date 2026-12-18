# Csoport: 24
# Feltetel: hasonlo_utasitassal_r2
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
    And the user navigates to "Data - Validity" and selects the "Criteria" tab
    And the user selects the "Error Alert" tab, enables "Show error message when invalid values are entered", enters a message, and clicks OK

  Scenario Outline: Validate Data Validity criteria for various input types
    When the user selects "<CriteriaType>" from the "Allow" dropdown
    And the user inputs "<Value>" into the selected range and presses "Enter"
    Then the system should display "<ExpectedResult>"

    Examples:
      | CriteriaType  | Value       | ExpectedResult          |
      | Text length   | 15 letters  | No message dialog       |
      | Text length   | 10 letters  | No message dialog       |
      | Text length   | 9 letters   | A stop message dialog   |
      | Text length   | blank       | A stop message dialog   |
      | Time          | 27:00       | No message dialog       |
      | Time          | 21:00       | No message dialog       |
      | Time          | 03:00:01    | A stop message dialog   |
      | Time          | letters     | A stop message dialog   |
      | Date          | 02/01/08    | No message dialog       |
      | Date          | 01/02/08    | No message dialog       |
      | Date          | 01/01/08    | A stop message dialog   |
      | Decimal       | 0.33333333  | No message dialog       |
      | Decimal       | =1/3        | No message dialog       |
      | Decimal       | 0.3         | A stop message dialog   |
      | Whole Numbers | 99          | No message dialog       |
      | Whole Numbers | 100         | No message dialog       |
      | Whole Numbers | 101         | A stop message dialog   |
      | Whole Numbers | 45.5        | A stop message dialog   |
