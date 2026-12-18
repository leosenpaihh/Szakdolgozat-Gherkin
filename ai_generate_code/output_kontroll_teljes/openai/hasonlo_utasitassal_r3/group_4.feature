# Csoport: 4
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html

Feature: Nested Table Operations

  Background: 
    Given the user has opened a new text document
    And the user has created a table and input data in cells

  Scenario Outline: Copying data in nested and outer tables
    When the user selects <selection_type> and copies
    And the user inserts another table <table_location>
    And the user selects a cell and pastes
    Then the data is pasted correctly, <pasting_result>
    And the user performs undo/redo <undo_redo_result>

    Examples:
      | selection_type            | table_location                       | pasting_result                                                                                              | undo_redo_result      |
      | row(s)                    | in a cell                          | The data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them.  | Successfully           |
      | column(s)                 | in a cell                          | The data is pasted from the cell, the data beyond the third table column are lost, and the second table does not add column for them.  | Successfully           |
      | row(s)                    | another table, less columns       | The data is pasted from the cell, the data beyond the second column are lost, and the table does not add column for them.  | Successfully           |
      | column(s)                 | another row in inner table        | These columns are pasted successfully                                | Successfully           |
      | row(s)                    | in another row in the inner table | These rows are pasted successfully                                        | Successfully           |
      | row(s)                    | last row in inner table           | These rows are pasted successfully                                        | Successfully           |
      | row(s)                    | inner table                        | The data is pasted from the cell, the data beyond the column are lost, the inner table does not add column for them.  | Successfully           |
