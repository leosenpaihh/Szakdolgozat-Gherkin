# Csoport: 4
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html

Feature: Nested Table Operations

  Background:
    Given a New a Text Document
    And I create a table, input some data in cells, and format the table

  Scenario: Copy row to inner table
    When I select row(s) and copy
    And I insert another table in a cell
    And I select a cell in the inner table and paste
    Then the data is pasted from the cell
    And the data beyond the inner table column are lost
    And the inner table does not add column for them
    And I perform Undo/Redo successfully

  Scenario: Copy column to another table
    When I select column(s) and copy
    And I insert another table, making sure the column is less than the first
    And I select a cell and paste
    Then the data is pasted from the cell
    And the data beyond the second table column are lost
    And the second table does not add column for them
    And I perform Undo/Redo successfully

  Scenario: Copy column to inner table
    When I select column(s) and copy
    And I insert another table in a cell, making sure the column is less than the first
    And I select a cell in the inner table and paste
    Then the data is pasted from the cell
    And the data beyond the inner table column are lost
    And the inner table does not add column for them
    And I perform Undo/Redo successfully

  Scenario: Copy column to other column
    When I create another table in a cell
    And I input some data in the inner table and format the table
    And I select column(s) in the inner table and copy
    And I put cursor in the last cell in another row and paste
    Then the data is pasted from the cell
    And the data beyond the column are lost
    And the inner table does not add column for them
    And the table adds rows for copied data
    And I perform Undo/Redo successfully
    And I put cursor in the first cell in the last row and paste
    Then these columns are pasted successfully
    And I perform Undo/Redo successfully

  Scenario: Copy row to another table
    When I select row(s) and copy
    And I insert another table, making sure the column is less than the first
    And I select a cell and paste
    Then the data is pasted from the cell
    And the data beyond the second column are lost
    And the table does not add column for them
    And I perform Undo/Redo successfully

  Scenario: Copy row to other row
    When I create another table in a cell
    And I input some data in the inner table and format the table
    And I select row(s) in the inner table and copy
    And I put cursor in the first cell in another row in the inner table and paste
    Then these rows are pasted successfully
    And I perform Undo/Redo successfully
    And I put cursor in the first cell in the last row in the inner table and paste
    Then these rows are pasted successfully
    And I perform Undo/Redo successfully
    And I put cursor in the middle cell in the inner table and paste
    Then the data is pasted from the cell
    And the data beyond the column are lost
    And the inner table does not add column for them
    And I perform Undo/Redo successfully
