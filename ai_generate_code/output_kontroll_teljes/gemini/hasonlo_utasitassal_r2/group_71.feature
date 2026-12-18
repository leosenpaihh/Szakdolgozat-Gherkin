# Csoport: 71
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html

Feature: Spreadsheet Data Validity Rules

  Background:
    Given I have launched the application and created a new spreadsheet

  Scenario Outline: Validate data entry using validity rules
    Given I select a cell in the spreadsheet
    When I open the Validity dialog
    And I set the criteria to "<allow_type>" with "<condition>" and value "<value>"
    And I configure the input help with title "<help_title>" and text "<help_text>"
    And I configure the error alert with action "<action>" and message "<error_title>"
    And I confirm the validity settings
    Then the input help should be displayed when the cell is selected
    And I input an invalid value "<invalid_value_1>" and trigger the error dialog
    And I accept the invalid input by clicking "OK"
    And I input an invalid value "<invalid_value_2>" and trigger the error dialog
    And I reject the invalid input by clicking "Cancel"
    And I input a valid value "<valid_value>" and the input is accepted

    Examples:
      | allow_type | condition | value | help_title | help_text | action | error_title | invalid_value_1 | invalid_value_2 | valid_value |
      | Time | greater than or equal to | 8:00 | Time | greater than or equal to 8:00 | Warning | Error | 7:30 | 6:00 | 8:00 |

  Scenario: Validate text length constraints
    Given I select a cell between row 32001 and 65536
    When I open the Validity dialog
    And I set the criteria to "Text Length" with "less than" and value "10"
    And I configure the input help with title "Title" and text "Tip"
    And I configure the error alert with action "Information" and message "Error"
    And I confirm the validity settings
    Then the input help should be displayed when the cell is selected
    And the tip should disappear when I click another cell
    When I input a string with length greater than 10 and trigger the error dialog
    And I accept the invalid input by clicking "OK"
    And I input "hijklmnopqrst" and trigger the error dialog
    And I reject the invalid input by clicking "Cancel"
    Then I input a string with length less than 10 and it is accepted
    And I input "10" and it is accepted
