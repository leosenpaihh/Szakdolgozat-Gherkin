# Csoport: 67
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html

Feature: Table operations in AOO

  Background:
    Given I open AOO

  Scenario: Create and verify table
    When I insert a table with 5 rows and 4 columns
    Then the table should be inserted successfully
    And the table row count should be 5 and column count should be 4
    When I save it as an odt file
    And I close AOO
    And I reopen the file
    Then the table row count should be 5 and column count should be 4
    And I close AOO

  Scenario Outline: Insert and delete table rows and columns
    When I insert a table with 5 rows and 4 columns
    And I insert <rows_to_add> rows and <cols_to_add> columns
    Then the row count should be <new_row_count> and column count should be <new_col_count>
    When I delete <rows_to_del> rows and <cols_to_del> columns
    Then the row count should be <final_row_count> and column count should be <final_col_count>
    And I close AOO

    Examples:
      | rows_to_add | cols_to_add | new_row_count | new_col_count | rows_to_del | cols_to_del | final_row_count | final_col_count |
      | 2           | 4           | 7             | 8             | 3           | 2           | 4               | 6               |
