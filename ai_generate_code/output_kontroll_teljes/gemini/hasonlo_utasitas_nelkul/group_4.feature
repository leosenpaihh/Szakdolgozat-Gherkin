# Csoport: 4
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html

Feature: Table Copying Operations

  Background:
    Given I have a new text document

  Scenario: Copy row to inner table
    Given I create a table with data and formatting
    When I select row(s) and copy
    And I insert another table in a cell
    And I select a cell in the inner table and paste
    Then the data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them
    And I perform Undo and Redo operations successfully

  Scenario: Copy column to another table
    Given I create a table with data and formatting
    When I select column(s) and copy
    And I insert another table with fewer columns than the first
    And I select a cell and paste
    Then the data is pasted from the cell, the data beyond the second table column are lost, and the second table does not add column for them
    And I perform Undo and Redo operations successfully

  Scenario: Copy column to inner table
    Given I create a table with data and formatting
    When I select column(s) and copy
    And I insert another table in a cell with fewer columns than the first
    And I select a cell in the inner table and paste
    Then the data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them
    And I perform Undo and Redo operations successfully

  Scenario: Copy column to other column in nested table
    Given I create a table and a nested table in a cell with data and formatting
    When I select column(s) in the inner table and copy
    And I put the cursor in the last cell of another row in the inner table and paste
    Then the data is pasted from the cell, the data beyond the column are lost, and the inner table does not add column for them, but the table adds rows
    And I perform Undo and Redo operations successfully
    When I put the cursor in the first cell in the last row and paste
    Then these columns are pasted successfully
    And I perform Undo and Redo operations successfully

  Scenario: Copy row to another table
    Given I create a table with data and formatting
    When I select row(s) and copy
    And I insert another table with fewer columns than the first
    And I select a cell and paste
    Then the data is pasted from the cell, the data beyond the second column are lost, and the table does not add column for them
    And I perform Undo and Redo operations successfully

  Scenario: Copy row to other row in nested table
    Given I create a table and a nested table in a cell with data and formatting
    When I select row(s) in the inner table and copy
    And I put the cursor in the first cell in another row in the inner table and paste
    Then these rows are pasted successfully
    And I perform Undo and Redo operations successfully
    When I put the cursor in the first cell in the last row in the inner table and paste
    Then these rows are pasted successfully
    And I perform Undo and Redo operations successfully
    When I put the cursor in a middle cell in the inner table and paste
    Then the data is pasted from the cell, the data beyond the column are lost, the inner table does not add column for them
    And I perform Undo and Redo operations successfully
