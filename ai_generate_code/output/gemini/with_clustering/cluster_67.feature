# Cluster: 67
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Table Management in AOO

Background:
Given AOO is opened

Scenario: Verify table creation and persistence
When I insert a table with 5 rows and 4 columns
Then the table should be inserted successfully
And the table should have 5 rows and 4 columns
When I save the document as an odt file
And I close AOO
And I reopen the document
Then the table should have 5 rows and 4 columns
And I can close AOO successfully

Scenario Outline: Verify table row and column manipulation
When I insert a table with 5 rows and 4 columns
And I insert <rows_to_add> rows and <cols_to_add> columns
Then <total_rows> rows and <total_cols> columns should be present
When I delete <rows_to_delete> rows and <cols_to_delete> columns
Then the table should have <final_rows> rows and <final_cols> columns
And I can close AOO successfully

Examples:
| rows_to_add | cols_to_add | total_rows | total_cols | rows_to_delete | cols_to_delete | final_rows | final_cols |
| 2           | 4           | 7          | 8          | 3              | 2              | 4          | 6          |