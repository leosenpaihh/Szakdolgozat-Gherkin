# Csoport: 4
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html

Feature: Table Copy and Paste Operations

Background:
Given a new text document is created
And a table is created and populated with data

Scenario Outline: Copying data between tables
Given the source data is selected as "<selection_type>"
When the data is copied
And the destination is "<destination_type>"
And the data is pasted
Then the data should be pasted starting from the cursor cell
And any data exceeding table boundaries should be lost
And the table should not add new columns
And undo and redo operations should work successfully

Examples:
| selection_type | destination_type |
| row | inner table cell |
| column | another table cell |
| column | inner table cell |
| row | another table cell |

Scenario Outline: Copying data within the same table structure
Given a nested table structure is created
And the source data is selected as "<selection_type>" from the inner table
When the cursor is placed in "<target_location>"
And the data is pasted
Then the operation should result in "<result_type>"
And undo and redo operations should work successfully

Examples:
| selection_type | target_location | result_type |
| column | last cell in another row | columns lost and rows added |
| column | first cell in the last row | success |
| row | first cell in another row | success |
| row | first cell in last row | success |
| row | middle cell in inner table | columns lost |
