# Cluster: 72
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-707_Number_Format.html
Feature: Number Format

  Scenario: Apply number format settings and verify copy paste and undo redo
    Given New a Text Document
    And Create a table, input some Number in cells
    When Click 'Table-)Number Format...'
    Then Number Format dialog pop up
    When Change Category to 'Number'
    And In Options section, Change the 'Decimal places' to 5 and 'Leading zeroes' to 4.
    And Check on 'Negative numbers red' and 'Thousands separator'
    And Click OK button
    Then Number Format dialog closed, the number in the cell should change the format as you setting in the dialog.
    When Copy the cell Number then paste it to another table cell
    Then Paste successfully and the format should be kept.
    When Undo/Redo
    Then Undo/Redo successfully
    And Manual
    And Importance:

# Source: AOOTest-708_Number_Format_-_Currency.html
Feature: Number Format Currency

  Scenario: Apply currency number format to table cells
    Given a new text document is created
    And a table is created with some numbers in cells
    When the user clicks 'Table->Number Format...'
    Then the Number Format dialog pops up
    When the user changes the Category to 'Currency'
    And selects one format
    And clicks the OK button
    Then the Number Format dialog closes
    And the number in the cell changes to the format set in the dialog
    When the user copies the cell number and pastes it into another table cell
    Then the paste succeeds and the format is kept
    When the user performs Undo and Redo
    Then Undo and Redo succeed

