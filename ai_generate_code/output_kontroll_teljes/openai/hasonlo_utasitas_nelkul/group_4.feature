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
    Given New a Text Document
    And create a table, input some data in cells, and format the table

  Scenario: Copy row to inner table
    When Select row(s), copy
    And Insert another table in a cell, select a cell in the inner table, paste
    Then The data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them.
    And Undo/Redo should be successful

  Scenario: Copy column to another table
    When Select column(s), copy
    And Insert another table, make sure the column is less than the first, select a cell, paste
    Then The data is pasted from the cell, the data beyond the second table column are lost, and the second table does not add column for them.
    And Undo/Redo should be successful

  Scenario: Copy column to inner table
    When Select column(s), copy
    And Insert another table in a cell, make sure the column is less than the first, select a cell in inner table, paste
    Then The data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them.
    And Undo/Redo should be successful

  Scenario: Copy column to other column
    Given Create another table in a cell, input some data in inner table, and format the table
    When Select column(s) in inner table, copy
    And For inner table, put cursor in the last cell in another row, paste
    Then The data is pasted from the cell, the data beyond the column are lost, and the inner table does not add column for them. The table adds rows for copied data
    And Undo/Redo should be successful
    When For inner table, put cursor in the first cell in the last row, paste
    Then These columns are pasted successfully
    And Undo/Redo should be successful

  Scenario: Copy row to another table
    When Select row(s), copy
    And Insert another table, make sure the column is less than the first, select a cell, paste
    Then The data is pasted from the cell, the data beyond the second column are lost, and the table does not add column for them.
    And Undo/Redo should be successful

  Scenario: Copy row to other row
    Given Create another table in a cell, input some data in inner table, and format the table
    When For inner table, select row(s), copy
    And Put cursor in first cell in another row in the inner table, paste
    Then These rows are pasted successfully
    And Undo/Redo should be successful
    When Put cursor in first cell in last row in the inner table, paste
    Then These rows are pasted successfully
    And Undo/Redo should be successful
    When Put cursor in middle cell in the inner table, paste
    Then The data is pasted from the cell, the data beyond the column are lost, the inner table does not add column for them.
    And Undo/Redo should be successful
