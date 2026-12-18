# Cluster: 56
# AI: OPENAI
# Tesztesetek száma: 2

Feature: UI Wording in Context Menu for Charts

  Background:
    Given a chart is input and selected
    And the chart is not in edit mode

  Scenario Outline: Check UI wording for context menu actions
    When the user right clicks the selected chart
    Then the UI wording should be "<expectedWording>"

    Examples:
      | expectedWording         |
      | Manual                  |
      | Importance:             |

  Scenario: New SC context menu wording
    Given the user is creating a new SC
    When the user right clicks the selected chart
    Then the UI wording should be "Manual"
    And the UI wording should be "Importance:"

  Scenario: New SW context menu wording
    Given the user is creating a new SW
    When the user right clicks the selected chart
    Then the UI wording should be "Manual"
    And the UI wording should be "Importance:"