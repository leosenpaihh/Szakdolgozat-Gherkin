# Csoport: 72
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: Table Number Formatting

  Background:
    Given a new text document is created
    And a table is created with numbers in cells

  Scenario Outline: Apply number formatting to table cells
    When the user opens the Table Number Format dialog
    And sets Category to <Category>
    And sets the following options: <DecimalPlaces>, <LeadingZeroes>, <NegativeRed>, <ThousandsSeparator>, <Format>
    And clicks the OK button
    Then the cell number format should be updated
    And copying and pasting the cell should retain the format
    And the undo and redo actions should function successfully

    Examples:
      | Category | DecimalPlaces | LeadingZeroes | NegativeRed | ThousandsSeparator | Format |
      | Number   | 5             | 4             | true        | true               | null   |
      | Currency | null          | null          | null        | null               | Euro   |
