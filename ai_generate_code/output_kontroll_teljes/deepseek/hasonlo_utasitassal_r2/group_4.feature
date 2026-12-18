# Csoport: 4
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html

Feature: Copy and paste table content

  Background:
    Given a new text document is created
    And a table is created with data in cells and formatted

  Scenario Outline: Copy row to another table
    Given a table is created and formatted with data
    When row(s) are selected and copied
    And another table is inserted with fewer columns than the first
    And a cell is selected and paste is performed
    Then the data is pasted from the cell
    And the data beyond the second table column are lost
    And the table does not add column for them
    When undo and redo are performed
    Then the operations are successfully undone and redone

  Scenario Outline: Copy column to another table
    Given a table is created and formatted with data
    When column(s) are selected and copied
    And another table is inserted with fewer columns than the first
    And a cell is selected and paste is performed
    Then the data is pasted from the cell
    And the data beyond the second table column are lost
    And the table does not add column for them
    When undo and redo are performed
    Then the operations are successfully undone and redone

  Scenario Outline: Nested table - copy row to inner table
    Given a table is created and formatted with data
    When row(s) are selected and copied
    And another table is inserted in a cell
    And a cell in the inner table is selected and paste is performed
    Then the data is pasted from the cell
    And the data beyond the inner table column are lost
    And the inner table does not add column for them
    When undo and redo are performed
    Then the operations are successfully undone and redone

  Scenario Outline: Nested table - copy column to inner table
    Given a table is created and formatted with data
    When column(s) are selected and copied
    And another table is inserted in a cell with fewer columns than the first
    And a cell in the inner table is selected and paste is performed
    Then the data is pasted from the cell
    And the data beyond the inner table column are lost
    And the inner table does not add column for them
    When undo and redo are performed
    Then the operations are successfully undone and redone

  Scenario Outline: Nested table - copy column to other column
    Given a table is created with another table in a cell and data in the inner table is formatted
    When column(s) in the inner table are selected and copied
    And the cursor is placed in the last cell in another row of the inner table and paste is performed
    Then the data is pasted from the cell
    And the data beyond the column are lost
    And the inner table does not add column for them
    And the table adds rows for copied data
    When undo and redo are performed
    Then the operations are successfully undone and redone
    When the cursor is placed in the first cell in the last row of the inner table and paste is performed
    Then these columns are pasted successfully
    When undo and redo are performed
    Then the operations are successfully undone and redone

  Scenario Outline: Nested table - copy row to other row
    Given a table is created with another table in a cell and data in the inner table is formatted
    When row(s) in the inner table are selected and copied
    And the cursor is placed in the first cell in another row of the inner table and paste is performed
    Then these rows are pasted successfully
    When undo and redo are performed
    Then the operations are successfully undone and redone
    When the cursor is placed in the first cell in the last row of the inner table and paste is performed
    Then these rows are pasted successfully
    When undo and redo are performed
    Then the operations are successfully undone and redone
    When the cursor is placed in the middle cell of the inner table and paste is performed
    Then the data is pasted from the cell
    And the data beyond the column are lost
    And the inner table does not add column for them
    When undo and redo are performed
    Then the operations are successfully undone and redone

  Examples:
    | test_case | description |
    | AOOTest-705 | Nested table - copy row to inner table |
    | AOOTest-691 | Copy column to another table |
    | AOOTest-703 | Nested table - copy column to inner table |
    | AOOTest-704 | Nested table - copy column to other column |
    | AOOTest-692 | Copy row to another table |
    | AOOTest-706 | Nested table - copy row to other row |
