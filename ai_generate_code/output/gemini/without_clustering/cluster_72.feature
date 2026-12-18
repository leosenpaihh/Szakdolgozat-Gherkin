# Cluster: 72
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-707_Number_Format.html
Feature: Number Format

  Scenario: Verify Number Format settings are applied and maintained
    Given a new text document is created
    And a table is created with a number in a cell
    When the user opens the Number Format dialog
    And the user sets Category to "Number"
    And the user sets Decimal places to 5
    And the user sets Leading zeroes to 4
    And the user checks "Negative numbers red"
    And the user checks "Thousands separator"
    And the user clicks OK
    Then the number format in the cell is updated according to the settings
    When the user copies the cell
    And the user pastes the number into another table cell
    Then the format is kept in the new cell
    When the user performs Undo
    Then the format change is reverted
    When the user performs Redo
    Then the format change is restored

# Source: AOOTest-708_Number_Format_-_Currency.html
Feature: Number Format - Currency

Scenario: Validate Currency format application and persistence
  Given a new text document is created
  And a table is created with numbers in cells
  When the user opens the Table Number Format dialog
  And the user changes the Category to Currency
  And the user selects a format and clicks the OK button
  Then the number format in the cell is updated
  When the user copies the cell number and pastes it into another table cell
  Then the format is successfully kept
  And the undo and redo actions are performed successfully

