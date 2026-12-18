# Csoport: 4
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html

Feature: Table Copy and Paste Operations

  Scenario Outline: Copy row from one table to another table
    Given a new text document
    And a table with data in cells and formatted
    When I select <selection> and copy
    And I insert another table with fewer columns than the first
    And I select a cell and paste
    Then the data is pasted from the cell
    And the data beyond the second table column is lost
    And the second table does not add columns
    When I undo and redo
    Then the operation succeeds

    Examples:
      | selection |
      | row(s)    |
      | column(s) |

  Scenario: Copy row from a table to an inner table
    Given a new text document
    And a table with data in cells and formatted
    When I select row(s) and copy
    And I insert another table in a cell
    And I select a cell in the inner table and paste
    Then the data is pasted from the cell
    And the data beyond the inner table column is lost
    And the inner table does not add columns
    When I undo and redo
    Then the operation succeeds

  Scenario: Copy column from a table to an inner table
    Given a new text document
    And a table with data in cells and formatted
    When I select column(s) and copy
    And I insert another table in a cell with fewer columns than the first
    And I select a cell in the inner table and paste
    Then the data is pasted from the cell
    And the data beyond the inner table column is lost
    And the inner table does not add columns
    When I undo and redo
    Then the operation succeeds

  Scenario: Copy column to another column in an inner table
    Given a new text document
    And a table with an inner table containing data and formatted
    When I select column(s) in the inner table and copy
    And I put the cursor in the last cell in another row and paste
    Then the data is pasted from the cell
    And the data beyond the column is lost
    And the inner table does not add columns
    And the table adds rows for copied data
    When I undo and redo
    Then the operation succeeds

  Scenario: Copy row to another row in an inner table
    Given a new text document
    And a table with an inner table containing data and formatted
    When I select row(s) in the inner table and copy
    And I put the cursor in the first cell in another row and paste
    Then the rows are pasted successfully
    When I undo and redo
    Then the operation succeeds
    When I put the cursor in the first cell in the last row and paste
    Then the rows are pasted successfully
    When I undo and redo
    Then the operation succeeds
    When I put the cursor in a middle cell and paste
    Then the data is pasted from the cell
    And the data beyond the column is lost
    And the inner table does not add columns
    When I undo and redo
    Then the operation succeeds
