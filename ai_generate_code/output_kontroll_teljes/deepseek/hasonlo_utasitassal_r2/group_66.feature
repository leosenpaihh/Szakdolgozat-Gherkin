# Csoport: 66
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html

Feature: Table AutoFit Column Width

  Background:
    Given a new text document is open

  Scenario: Adjust column width in a nested table using AutoFit Column Width dialog
    When the user creates a table and inserts another table in a cell
    And the user inputs some data in the inner table
    And the user selects menu Table -> AutoFit -> Column Width
    Then the Column width dialog pops up
    When the user modifies the width and confirms with OK
    Then the column width is set correctly

  Scenario: AutoFit Optimal Column Width adjusts column to match cell contents in a nested table
    When the user creates a table and inserts another table in a cell
    And the user inputs data with different string lengths in the inner table
    And the user moves the cursor to the inner table and changes the column width
    And the user selects menu Table -> AutoFit -> Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    When the user performs Undo and Redo
    Then the operation succeeds
