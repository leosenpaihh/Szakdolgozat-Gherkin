# Csoport: 72
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: Number Format in Table

  Scenario Outline: Apply and preserve number format settings for a table cell
    Given a new text document is created
    And a table is created with numbers entered in cells
    When the user opens the Table > Number Format dialog
    And the user sets the Category to "<category>"
    And the user configures the format options "<options>"
    And the user clicks OK
    Then the Number Format dialog closes
    And the number in the cell is formatted according to the settings
    When the user copies the formatted cell and pastes it into another table cell
    Then the pasted content keeps the number format
    When the user performs Undo then Redo
    Then Undo and Redo complete successfully

    Examples:
      | category | options                                                              |
      | Number   | Decimal places 5, Leading zeroes 4, Negative numbers red, Thousands separator |
      | Currency | Select one currency format                                           |
