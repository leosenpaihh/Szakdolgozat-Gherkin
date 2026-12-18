# Csoport: 66
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html

Feature: Table Column Width AutoFit

  Scenario: AutoFit Column Width on nested table
    Given a new text document is open
    And a table is created with another table inserted in a cell
    And data is entered in the inner table
    When the user selects the menu Table > AutoFit > Column Width
    Then the Column Width dialog pops up
    When the user modifies the width and confirms with OK
    Then the column width is set correctly

  Scenario: Optimal Column Width on nested table
    Given a new text document is open
    And a table is created with another table inserted in a cell
    And data with different string lengths is entered in the inner table
    When the cursor is moved to the inner table
    And the column width is changed
    And the user selects the menu Table > AutoFit > Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    When the user performs Undo and Redo
    Then the operations complete successfully
