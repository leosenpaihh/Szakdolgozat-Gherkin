# Csoport: 66
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html

Feature: Table Column Width Management

  Scenario: AOOTest-700 Nested Table Column Width
    Given a new text document is created
    And a table is created
    And another table is inserted into a cell of the first table
    And some data is input into the inner table
    When the user selects menu Table -> AutoFit -> Column Width
    Then the Column width dialog pops up
    And the user modifies the width and clicks OK
    Then the width is set correctly

  Scenario: AOOTest-683 AutoFit Column Width
    Given a new text document is created
    And a table is created
    And another table is inserted into a cell of the first table
    And data with different string lengths is input into the inner table
    When the cursor is moved to the inner table
    And the user changes the column width
    And the user selects menu Table -> AutoFit -> Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    And the Undo and Redo actions are performed successfully
