# Cluster: 72
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Number Format Functionality

  Background:
    Given a user has opened a new text document

  Scenario Outline: Apply number format to cell
    When the user creates a table and inputs some numbers in cells
    And the user clicks 'Table-)Number Format...'
    Then the Number Format dialog should pop up
    When the user changes the category to '<Category>'
    And <Action1>
    And <Action2>
    And the user clicks OK button
    Then the Number Format dialog should close and the number in the cell should change format as set in the dialog
    When the user copies the cell number and pastes it to another table cell
    Then the paste should be successful and the format should be kept
    When the user performs Undo/Redo
    Then the Undo/Redo should be successful

  Examples:
    | Category  | Action1                                              | Action2                                                  |
    | Number    | Change 'Decimal places' to 5 and 'Leading zeroes' to 4. | Check 'Negative numbers red' and 'Thousands separator' |
    | Currency   | Select one format                                   |                                                        |