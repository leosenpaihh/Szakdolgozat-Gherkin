# Csoport: 66
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html

Feature: Table Column Width Adjustment

  Background:
    Given a new text document

  Scenario Outline: Nested table column width adjustment
    When the user creates a table, inserts another table in a cell, and inputs data in the inner table
    And selects the menu "Table -> AutoFit -> Column Width"
    Then the column width dialog pops up
    When the user modifies the width and clicks OK
    Then the width is set correctly

  Examples:
    | Test Case                                   |
    | AOOTest-700_Nested_Table_-_Column_Width    |

  Scenario Outline: AutoFit column width adjustment
    When the user creates a table, inserts another table in a cell, inputs data in the inner table with different string lengths
    And moves the cursor to the inner table, changes the column width, and selects the menu "Table -> AutoFit -> Optimal Column Width"
    Then the column width is adjusted to match the contents of the cell
    When the user performs an undo/redo action
    Then the operation is successful

  Examples:
    | Test Case                               |
    | AOOTest-683_20121024_AutoFit_-_Column  |
