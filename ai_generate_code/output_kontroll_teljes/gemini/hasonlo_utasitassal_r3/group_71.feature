# Csoport: 71
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html

Feature: Spreadsheet Data Validity Rules

  Background:
    Given I have a new spreadsheet document open

  Scenario Outline: Configure and verify data validity rules for cells
    Given I select cells for the validity rule
    When I navigate to Data then Validity
    And I set the criteria to "<criteria_type>" with condition "<condition>" and value "<value>"
    And I configure input help with title "<help_title>" and text "<help_text>"
    And I configure error alert with action "<action>" and title "<error_title>"
    And I click OK
    Then the input help should be displayed when the cell is selected
    And entering a value "<invalid_value>" triggers an alert
    And clicking "<button_action>" after invalid input results in "<final_state>"
    And entering a valid value "<valid_value>" is accepted

    Examples:
      | criteria_type | condition            | value | help_title | help_text                      | action      | error_title | invalid_value | button_action | final_state | valid_value |
      | Time          | greater than or equal to | 8:00  | Time       | greater than or equal to 8:00  | Warning     | Error Title | 7:30          | OK            | accepted    | 8:00        |
      | Text Length   | less than            | 10    | Text Tip   | Text help content              | Information | Error Title | 12345678901   | OK            | accepted    | 5 chars     |

  Scenario: Validate input cancellation for text length
    Given I select a cell between row 32001 and 65536
    When I configure Data Validity for Text Length less than 10 with Information action
    And I enter a string with length greater than 10
    And I click Cancel
    Then the input is canceled
    And entering a valid number 10 is accepted
