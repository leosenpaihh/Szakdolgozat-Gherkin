# Csoport: 67
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html

Feature: Table Operations in AOO

  Background:
    Given Open AOO

  Scenario Outline: Test table can be inserted and validated
    When Insert a table:<initial_rows> rows,<initial_columns> columns
    Then table can be inserted successfully
    And table row count is <expected_rows>, column count is <expected_columns>
    And Close AOO
    And Can close AOO successfully

    Examples:
      | initial_rows | initial_columns | expected_rows | expected_columns |
      | 5            | 4               | 5             | 4                 |

  Scenario Outline: Test table row/column insert and delete operations
    When Insert a table:<initial_rows> rows,<initial_columns> columns
    Then table can be inserted successfully
    When Insert <new_rows> rows, and <new_columns> columns
    Then <insert_message>
    And table row count change to <updated_rows>, column count change to <updated_columns>
    When Delete <delete_rows> rows and <delete_columns> columns
    Then <delete_message>
    And table row count change to <final_rows>, column count change to <final_columns>
    And Close AOO
    And Can close AOO successfully

    Examples:
      | initial_rows | initial_columns | new_rows | new_columns | expected_rows | expected_columns | insert_message                                     | updated_rows | updated_columns | delete_rows | delete_columns | delete_message                                  | final_rows | final_columns |
      | 5            | 4               | 2        | 4           | 7             | 8                 | 2 rows and 4 columns can be inserted successfully | 7           | 8               | 3           | 2              | can delete row and column successfully          | 4          | 6             |
