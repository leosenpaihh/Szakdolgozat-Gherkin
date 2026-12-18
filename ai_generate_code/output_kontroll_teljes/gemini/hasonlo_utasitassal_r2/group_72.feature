# Csoport: 72
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: Table Number Formatting

  Background:
    Given a new text document is created
    And a table is created with numbers in cells

  Scenario Outline: Apply number formatting to table cells
    When the user opens the Number Format dialog
    And changes the category to <category>
    And sets the options to <options>
    And clicks the OK button
    Then the number in the cell should reflect the selected format
    And the format should be preserved when the cell is copied and pasted to another table cell
    And the undo and redo actions should work successfully

    Examples:
      | category | options                                                                      |
      | Number   | Decimal places: 5, Leading zeroes: 4, Negative numbers red: true, Thousands separator: true |
      | Currency | Format: selected                                                             |
