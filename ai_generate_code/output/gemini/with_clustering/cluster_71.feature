# Cluster: 71
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Spreadsheet Data Validity Rules

  Background:
    Given I have launched the application and created a new spreadsheet document

  Scenario Outline: Configure and verify spreadsheet data validity rules
    Given I select a cell in the spreadsheet
    When I open the Data Validity dialog
    And I select "<criteria_type>" in the Allow field
    And I select "<operator>" in the Data field
    And I input "<threshold_value>" in the Value field
    And I configure the Input Help tab with title "<help_title>" and text "<help_text>"
    And I enable show input help when cell is selected
    And I configure the Error Alert tab with action "<action_type>" title "<error_title>" and message "<error_message>"
    And I click OK in the Validity dialog
    Then the input help should be displayed when the cell is selected
    When I enter "<invalid_value_1>" in the cell
    Then an error dialog of type "<action_type>" should appear
    When I click OK in the error dialog
    Then the input should be accepted
    When I enter "<invalid_value_2>" in the cell
    Then an error dialog of type "<action_type>" should appear
    When I click Cancel in the error dialog
    Then the input should be rejected
    When I enter "<valid_value>" in the cell
    Then the input should be accepted

    Examples:
      | criteria_type | operator               | threshold_value | help_title | help_text                 | action_type | error_title | error_message | invalid_value_1 | invalid_value_2 | valid_value |
      | Time          | greater than or equal to | 8:00            | Time       | greater than or equal to 8:00 | Warning     | Error       | Invalid entry | 7:30            | 6:00            | 8:00        |
      | Text Length   | less than              | 10              | Limit      | Enter less than 10 chars    | Information | Error       | Invalid entry | 12345678901     | hijklmnopqrst   | 123         |