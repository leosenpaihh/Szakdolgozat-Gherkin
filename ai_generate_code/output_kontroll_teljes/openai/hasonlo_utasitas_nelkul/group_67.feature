# Csoport: 67
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html

Feature: Table Management in AOO

  Background: 
    Given Open AOO

  Scenario: Create and verify table
    When Insert a table with 5 rows and 4 columns
    Then the table can be inserted successfully
    And the table row count is 5
    And the table column count is 4
    When save it as odt file
    And close and reopen AOO
    Then verify the inserted table

  Scenario: Insert and delete rows and columns
    When Insert a table with 5 rows and 4 columns
    Then the table can be inserted successfully
    When Insert 2 rows and 4 columns
    Then 2 rows and 4 columns can be inserted successfully
    And the row count changes to 7
    And the column count changes to 8
    When Delete 3 rows and 2 columns
    Then rows and columns can be deleted successfully
    And the row count changes to 4
    And the column count changes to 6
    When close AOO
    Then AOO can be closed successfully
