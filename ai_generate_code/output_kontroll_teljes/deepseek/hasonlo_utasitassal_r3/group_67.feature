# Csoport: 67
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html

Feature: Table operations in AOO

  Scenario: Create table and verify persistence after save, close, and reopen
    Given AOO is open
    When I insert a table with 5 rows and 4 columns
    Then the table can be inserted successfully
    And the table row count is 5
    And the table column count is 4
    When I save the document as odt file, close and reopen it
    Then the inserted table row count is 5
    And the inserted table column count is 4
    When I close AOO
    Then AOO can be closed successfully

  Scenario: Insert and delete table rows and columns
    Given AOO is open
    When I insert a table with 5 rows and 4 columns
    Then the table can be inserted successfully
    When I insert 2 rows and 4 columns into the table
    Then 2 rows and 4 columns can be inserted successfully
    And the row count changes to 7
    And the column count changes to 8
    When I delete 3 rows and 2 columns from the table
    Then rows and columns can be deleted successfully
    And the row count changes to 4
    And the column count changes to 6
    When I close AOO
    Then AOO can be closed successfully
