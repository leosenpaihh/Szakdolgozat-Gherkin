# Csoport: 72
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: Number Format

  Scenario: AOOTest-707 Number Format
    Given a new Text Document is created
    And a table is created and some numbers are entered in cells
    When the user clicks "Table -> Number Format..."
    Then the Number Format dialog pops up
    When the user changes the Category to "Number"
    And in the Options section, changes "Decimal places" to 5 and "Leading zeroes" to 4
    And checks "Negative numbers red" and "Thousands separator"
    And clicks the OK button
    Then the Number Format dialog closes and the number in the cell changes format as configured in the dialog
    When the user copies the cell Number and pastes it to another table cell
    Then the paste succeeds and the format is kept
    When the user performs Undo/Redo
    Then Undo/Redo succeeds

  Scenario: AOOTest-708 Number Format - Currency
    Given a new Text Document is created
    And a table is created and some numbers are entered in cells
    When the user clicks "Table -> Number Format..."
    Then the Number Format dialog pops up
    When the user changes the Category to "Currency"
    And selects one Format
    And clicks the OK button
    Then the Number Format dialog closes and the number in the cell changes format as configured in the dialog
    When the user copies the cell Number and pastes it to another table cell
    Then the paste succeeds and the format is kept
    When the user performs Undo/Redo
    Then Undo/Redo succeeds
