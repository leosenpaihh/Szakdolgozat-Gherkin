# Csoport: 133
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Table and Pivot Table Data Manipulation

Scenario: Nested Table Copy and Paste
Given a new text document is created
And a table is created with data and formatting
When I select a row and copy it
And I insert an inner table in a cell
And I select a cell in the inner table and paste
Then the data is pasted from the cell
But data beyond the inner table column are lost and the inner table does not add columns
And Undo and Redo operations function successfully

Scenario Outline: Drag and move data relative to a Pivot Table
Given a spreadsheet document is created
And I input data into cells
And I create a Pivot table from the data
When I drag and move rows or columns <move_location>
And I refresh the Pivot table
Then the selected rows or columns are moved correctly
And the Pivot table status is <status>

Examples:
| move_location | status |
| inside Pivot table | refreshed and not affected |
| to the data source | refreshed and updated |
