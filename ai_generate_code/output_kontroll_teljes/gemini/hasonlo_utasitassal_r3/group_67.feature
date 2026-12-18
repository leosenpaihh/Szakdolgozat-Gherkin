# Csoport: 67
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html

Feature: OpenOffice Table Management

Background:
Given AOO is open

Scenario: Create and save a table
When I insert a table with 5 rows and 4 columns
Then the table should be inserted successfully
And the table should have 5 rows and 4 columns
When I save the document as an ODT file
And I close AOO
And I reopen the document
Then the table should have 5 rows and 4 columns
And I close AOO

Scenario Outline: Modify table structure
When I insert a table with 5 rows and 4 columns
Then the table should be inserted successfully
When I insert <row_add> rows and <col_add> columns
Then <row_total> rows and <col_add> columns should be inserted successfully
And the row count should be <row_total>
And the column count should be <col_total>
When I delete <row_del> rows and <col_del> columns
Then the deletion should be successful
And the row count should be <row_final>
And the column count should be <col_final>
And I close AOO

Examples:
| row_add | col_add | row_total | col_total | row_del | col_del | row_final | col_final |
| 2       | 4       | 7         | 8         | 3       | 2       | 4         | 6         |
