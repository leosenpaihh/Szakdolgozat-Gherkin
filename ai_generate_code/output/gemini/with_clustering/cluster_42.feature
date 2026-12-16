# Cluster: 42
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Validity criteria functionality in Spreadsheet

  Background:
    Given the application is launched
    And a new SC document is created
    And the Validity dialog is opened
    And the Criteria tab is selected
    And Cell range is selected from the Allow dropdown
    And the Shrink button is clicked

  Scenario Outline: Verify inputting values into the shrink window
    When I directly input "<value>" into the shrink window
    And I click the Shrink button
    Then the shrink window closes and returns to the Validity dialog
    And I click OK in the Validity dialog
    And the Criteria works normally for "<input_character>"

    Examples:
      | value            | input_character |
      | $A.$C$12:$E$15   | A1              |

  Scenario: Verify combining manual input and mouse selection in shrink window
    When I directly input "$A.$C$12:$E$15" into the shrink window
    And I click the Shrink button
    Then the shrink window closes and returns to the Validity dialog
    And I click OK in the Validity dialog