# Csoport: 133
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Nested Table Operations

Scenario: Copy row to inner table
Given a new text document is created
And a table is created and populated with data and formatting
When I select the table row and copy it
And I insert an inner table into a cell
And I select a cell in the inner table and paste
Then the data is pasted into the cell
But data beyond the inner table column is lost
And the inner table does not add a column
And the undo and redo functions work successfully

Feature: Pivot Table Functionality

Scenario: Drag and move data from row or column header bar
Given a spreadsheet document is created
And data is input into cells
And a pivot table is created from the data
When I drag and move rows or columns to a position inside the pivot table
Then the selected rows or columns are moved to the position correctly
When I refresh the pivot table
Then the pivot table is refreshed and remains unaffected
When I drag and move rows or columns to the data input area
Then the selected rows or columns are moved to the position correctly
When I refresh the pivot table
Then the pivot table is refreshed and updated with the new inserted data
