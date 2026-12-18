# Csoport: 67
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html

Feature: Table operations in AOO

Scenario: Insert a table and verify after save and reopen
Given AOO is open
When I insert a table with 5 rows and 4 columns
Then the table can be inserted successfully
And the table row count is 5 and column count is 4
When I close AOO
Then AOO can close successfully

Scenario: Insert and delete table rows and columns
Given AOO is open
When I insert a table with 5 rows and 4 columns
Then the table can be inserted successfully
When I insert 2 rows and 4 columns
Then 2 rows and 4 columns can be inserted successfully
And the row count changes to 7 and column count changes to 8
When I delete 3 rows and 2 columns
Then rows and columns can be deleted successfully
And the row count changes to 4 and column count changes to 6
When I close AOO
Then AOO can close successfully
