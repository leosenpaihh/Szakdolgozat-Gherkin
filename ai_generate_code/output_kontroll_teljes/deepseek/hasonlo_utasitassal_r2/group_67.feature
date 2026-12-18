# Csoport: 67
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html

Feature: Table operations in AOO

  Background:
    Given AOO is open

  Scenario: Insert and verify table after saving and reopening
    When I insert a table with 5 rows and 4 columns
    Then the table is inserted successfully
    And the table row count is 5
    And the table column count is 4
    When I save the document as an odt file and close AOO
    Then AOO closes successfully
    When I reopen the document
    Then the table row count is 5
    And the table column count is 4

  Scenario Outline: Insert and delete table rows and columns
    When I insert a table with 5 rows and 4 columns
    Then the table is inserted successfully
    When I insert <insert_rows> rows and <insert_columns> columns
    Then the row count changes to <row_count_after_insert>
    And the column count changes to <column_count_after_insert>
    When I delete <delete_rows> rows and <delete_columns> columns
    Then the rows and columns are deleted successfully
    And the row count changes to <row_count_after_delete>
    And the column count changes to <column_count_after_delete>
    When I close AOO
    Then AOO closes successfully

    Examples:
      | insert_rows | insert_columns | row_count_after_insert | column_count_after_insert | delete_rows | delete_columns | row_count_after_delete | column_count_after_delete |
      | 2           | 4              | 7                      | 8                         | 3           | 2              | 4                      | 6                         |
