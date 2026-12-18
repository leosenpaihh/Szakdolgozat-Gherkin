# Csoport: 4
# Feltetel: hasonlo_utasitassal_r2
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
    And Create a table, input some data in cells, and format the table

  Scenario Outline: Copying data between tables
    When Select <selection_type>, copy
    And Insert another table, make sure the column is <column_condition>, select a cell, paste
    Then The data is pasted from the cell, the data beyond the <boundary> are lost, and the <table_type> does not add column for them.
    And Undo/Redo, Successfully

  Examples:
    | selection_type     | column_condition             | boundary         | table_type      |
    | row(s)             | less than the first          | second column    | table           |
    | column(s)          | less than the first          | inner table column| inner table     |

  Scenario: Copying data into an inner table
    When Select row(s), copy
    And Insert another table in a cell, select a cell in the inner table, paste
    Then The data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them.
    And Undo/Redo, Successfully

  Scenario: Copying row to another row in inner table
    Given Create a table, create another table in a cell, input some data in inner table, and format the table
    When For inner table, select row(s), copy
    And Put cursor in first cell in another row in the inner table, paste
    Then These rows are pasted successfully
    And Undo/Redo, Successfully
    When Put cursor in first cell in last row in the inner table, paste
    Then These rows are pasted successfully
    And Undo/Redo, Successfully
    When Put cursor in middle cell in the inner table, paste
    Then The data is pasted from the cell, the data beyond the column are lost, the inner table does not add column for them.
    And Undo/Redo, Successfully
