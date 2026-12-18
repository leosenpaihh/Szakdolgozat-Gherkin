# Csoport: 66
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html

Feature: Table AutoFit functionality in nested tables

  Scenario Outline: Adjusting column width in nested tables
    Given a new text document is created
    And a table is created
    And another table is inserted into a cell of the first table
    And some data is input into the inner table
    When the user performs <action> on the inner table
    Then the <result> occurs
    And the action can be undone and redone successfully

    Examples:
      | action                                           | result                                                    |
      | Select menu Table-AutoFit-Column Width and set   | The Column width dialog pops up and is set correctly      |
      | Select menu Table-AutoFit-Optimal Column Width   | The column width is adjusted to match the cell contents   |
