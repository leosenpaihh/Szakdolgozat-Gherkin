# Cluster: 138
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Spreadsheet Cell Property Formatting for Numbers

  Background:
    Given a new spreadsheet is created
    And numbers are input into some cells
    And the cells are selected

  Scenario Outline: Verify Negative numbers red property in Format Cells
    When the Format Cells dialog is opened
    And the Numbers tab is activated
    Then the Negative numbers red check box should be disabled when category is General
    When the category is changed to "<category>"
    Then the Negative numbers red check box should be enabled
    When the Negative numbers red check box is checked
    Then the preview field updates
    When the OK button is clicked
    Then the specified number format is applied with negative numbers in red
    When the Negative numbers red check box is unchecked
    Then negative numbers display in default color
    And undo and redo operations perform properly
    And the file can be saved and reopened successfully

    Examples:
      | category |
      | Number   |
      | Percent  |
      | Currency |

  Scenario Outline: Verify Thousands separator property in Format Cells
    When the Format Cells dialog is opened
    And the Numbers tab is activated
    Then the Thousands separator check box should be disabled when category is General
    When the category is changed to "<category>"
    Then the Thousands separator check box should be enabled
    When the Thousands separator check box is checked
    Then the preview field updates
    When the OK button is clicked
    Then the specified number format is applied with proper separators
    When the Thousands separator check box is unchecked
    Then the format is applied correctly
    And undo and redo operations perform properly
    And the file can be saved and reopened successfully

    Examples:
      | category |
      | Number   |
      | Percent  |
      | Currency |