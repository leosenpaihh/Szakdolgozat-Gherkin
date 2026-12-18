# Csoport: 66
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html

Feature: Table AutoFit functionality

  Background:
    Given a new text document is opened

  Scenario: Nested Table - Column Width
    Given a table is created
    And a nested table is inserted into a cell
    And data is input in the inner table
    When the user selects Table > AutoFit > Column Width
    Then the Column width dialog pops up
    And the width is modified and saved correctly

  Scenario: AutoFit - Optimal Column Width
    Given a table is created
    And a nested table with varying string lengths is inserted into a cell
    When the cursor is moved to the inner table
    And the user selects Table > AutoFit > Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    And the action can be undone and redone successfully
