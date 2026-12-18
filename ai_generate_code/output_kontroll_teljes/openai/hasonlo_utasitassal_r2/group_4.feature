# Csoport: 4
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html

Feature: Nested Table Copy and Paste Operations

  Background:
    Given a user has opened a new text document
    And the user creates a table, inputs some data in cells, and formats the table

  Scenario Outline: Copy operations on nested tables
    When the user selects <selection_type> and copies it
    And the user inserts another table in a cell and selects a cell in the inner table, pastes
    Then <paste_result>
    And the user performs Undo/Redo operation
    Then the operation is <undo_redo_result>

    Examples:
      | selection_type      | paste_result                                                                                       | undo_redo_result |
      | row(s)              | The data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them. | Successfully      |
      | column(s)           | The data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them. | Successfully      |
      | column(s) in inner table | The data is pasted from the cell, the data beyond the column are lost, and the inner table does not add column for them. The table adds rows for copied data | Successfully      |

  Scenario: Copy row to another table
    When the user selects row(s) and copies it
    And the user inserts another table, makes sure the column is less than the first, and selects a cell, pastes
    Then the data is pasted from the cell, the data beyond the second column are lost, and the table does not add column for them.
    And the user performs Undo/Redo operation
    Then the operation is Successfully

  Scenario: Copy row to other row in inner table
    Given the user creates another table in a cell and inputs some data in the inner table 
    When the user selects row(s) in the inner table and copies it
    And the user puts cursor in the first cell in another row in the inner table and pastes
    Then these rows are pasted successfully
    And the user performs Undo/Redo operation
    Then the operation is Successfully
    And the user puts cursor in the first cell in the last row in the inner table and pastes
    Then these rows are pasted successfully
    And the user performs Undo/Redo operation
    Then the operation is Successfully
    And the user puts cursor in the middle cell in the inner table and pastes
    Then the data is pasted from the cell, the data beyond the column are lost, the inner table does not add column for them.
    And the user performs Undo/Redo operation
    Then the operation is Successfully
