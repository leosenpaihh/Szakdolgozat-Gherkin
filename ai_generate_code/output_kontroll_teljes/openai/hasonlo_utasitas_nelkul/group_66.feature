# Csoport: 66
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html

Feature: Table Column Width Adjustments

  Background:
    Given a new text document is created
    And a table is created and another table is inserted in a cell
    And some data is input in the inner table

  Scenario: Nested table column width adjustment
    When the user selects the menu Table -> AutoFit -> Column Width
    Then the Column width dialog pops up
    And the user modifies the width and clicks OK
    Then the width is set correctly

  Scenario: AutoFit optimal column width adjustment
    Given the string length in the inner table is different
    When the cursor is moved to the inner table and the column width is changed
    And the user selects the menu Table -> AutoFit -> Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    And the user performs an undo/redo action
    Then it is successful
