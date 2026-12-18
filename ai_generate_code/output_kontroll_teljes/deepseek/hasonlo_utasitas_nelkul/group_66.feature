# Csoport: 66
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html

Feature: AutoFit Column Width

  Scenario: Nested table column width dialog
    Given a new text document is created
    When a table is created and another table is inserted in a cell with data in the inner table
    And the menu Table -> AutoFit -> Column Width is selected
    Then the Column width dialog pops up
    When the width is modified and OK is clicked
    Then the width is set correctly

  Scenario: AutoFit optimal column width for nested table
    Given a new text document is created
    When a table is created and another table is inserted in a cell with data in the inner table having different string lengths
    And the cursor is moved to the inner table and column width is changed
    And the menu Table -> AutoFit -> Optimal Column Width is selected
    Then the column width is adjusted to match the contents of the cell
    When Undo/Redo is performed
    Then it succeeds
