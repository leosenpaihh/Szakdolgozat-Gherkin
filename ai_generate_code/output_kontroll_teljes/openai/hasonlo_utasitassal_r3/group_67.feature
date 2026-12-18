# Csoport: 67
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html

Feature: Table Management in AOO

  Background: 
    Given Open AOO

  Scenario Outline: Table creation and checking
    When Insert a table:<initial_rows> rows,<initial_columns> columns
    Then table can be inserted successfully
    And table row count is <final_rows>, column count is <final_columns>
    And Close AOO
    Then Can close AOO successfully

    Examples:
      | initial_rows | initial_columns | final_rows | final_columns |
      | 5            | 4               | 5          | 4             |

  Scenario Outline: Table insertion and deletion of rows and columns
    When Insert a table:<initial_rows> rows,<initial_columns> columns
    Then table can be inserted successfully
    When Insert <added_rows> rows and <added_columns> columns
    Then <added_rows> rows and <added_columns> columns can be inserted successfully
    And row count changes to <new_row_count>, column count changes to <new_column_count>
    When Delete <deleted_rows> rows and <deleted_columns> columns
    Then can delete rows and columns successfully
    And row count changes to <final_row_count>, column count changes to <final_column_count>
    And Close AOO
    Then Can close AOO successfully

    Examples:
      | initial_rows | initial_columns | added_rows | added_columns | new_row_count | new_column_count | deleted_rows | deleted_columns | final_row_count | final_column_count |
      | 5            | 4               | 2          | 4             | 7              | 8                | 3            | 2               | 4                | 6                   |
