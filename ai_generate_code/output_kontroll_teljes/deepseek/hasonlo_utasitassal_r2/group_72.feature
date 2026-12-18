# Csoport: 72
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: Number Format in Tables

  Scenario: Apply Number format with custom options
    Given a new text document is created
    And a table is created with numbers in cells
    When the user clicks Table - Number Format
    Then the Number Format dialog pops up
    When the user changes Category to Number
    And sets Decimal places to 5 and Leading zeroes to 4
    And checks Negative numbers red and Thousands separator
    And clicks OK
    Then the Number Format dialog closes
    And the number in the cell changes format as set in the dialog
    When the user copies the cell number and pastes it to another table cell
    Then the paste succeeds and the format is kept
    When the user performs Undo then Redo
    Then Undo and Redo succeed

  Scenario: Apply Currency format
    Given a new text document is created
    And a table is created with numbers in cells
    When the user clicks Table - Number Format
    Then the Number Format dialog pops up
    When the user changes Category to Currency
    And selects one format
    And clicks OK
    Then the Number Format dialog closes
    And the number in the cell changes format as set in the dialog
    When the user copies the cell number and pastes it to another table cell
    Then the paste succeeds and the format is kept
    When the user performs Undo then Redo
    Then Undo and Redo succeed
