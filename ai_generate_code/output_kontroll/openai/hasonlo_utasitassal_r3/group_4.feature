# Csoport: 4
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html

Feature: Copying Data in Tables

  Background: 
    Given a user has opened a new text document
    And the user has created a table, input some data in cells, and formatted the table

  Scenario Outline: Copying Rows and Columns in Tables
    When the user selects <selection_type>
    And the user copies the selected <selection_type>
    And the user inserts another table, ensuring the column is less than the first
    And the user selects a cell
    And the user pastes
    Then the data is pasted from the cell
    And the data beyond the table column is lost
    And the table does not add a column for them
    And the user successfully uses Undo/Redo

  Examples:
    | selection_type        |
    | row(s)                |
    | column(s)             |

  Scenario Outline: Nested Table Operations
    Given the user creates another table in a cell
    And the user inputs some data in the inner table and formats it
    When the user selects <selection_type> in the inner table
    And the user copies the selected <selection_type>
    And the user puts the cursor in <paste_position> in another row
    And the user pastes
    Then the data is pasted successfully
    And the user successfully uses Undo/Redo

  Examples:
    | selection_type | paste_position                  |
    | row(s)         | first cell in another row       |
    | column(s)      | last cell in another row        |
    | row(s)         | middle cell in the inner table   |

  Scenario: Copy column to another table
    When the user selects column(s)
    And the user copies
    And the user inserts another table, making sure the column is less than the first
    And the user selects a cell
    And the user pastes
    Then the data is pasted from the cell
    And the data beyond the second column is lost
    And the table does not add a column for them
    And the user successfully uses Undo/Redo

  Scenario: Copy row to another table
    When the user selects row(s)
    And the user copies
    And the user inserts another table, making sure the column is less than the first
    And the user selects a cell
    And the user pastes
    Then the data is pasted from the cell
    And the data beyond the second column is lost
    And the table does not add a column for them
    And the user successfully uses Undo/Redo

  Scenario: Inner table operations
    Given a user has created another table in a cell
    And the user has inputted some data in the inner table
    When the user selects column(s) in the inner table
    And the user copies
    And the user puts the cursor in the last cell in another row
    And the user pastes
    Then the data is pasted successfully
    And the user successfully uses Undo/Redo
    And the user puts the cursor in the first cell in the last row
    And the user pastes
    Then these columns are pasted successfully
    And the user successfully uses Undo/Redo
    And the user puts the cursor in the middle cell in the inner table
    And the user pastes
    Then the data is pasted from the cell
    And the data beyond the column is lost
    And the inner table does not add a column for them
    And the user successfully uses Undo/Redo
