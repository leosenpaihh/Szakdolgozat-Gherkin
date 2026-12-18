# Csoport: 84
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html

Feature: Drag and move data from row column header bar

Background:
Given I have launched the application
And I have created a spreadsheet document
And I have input data into cells

Scenario Outline: Verify <feature> is not lost when moving rows or columns
When I add <feature> to the data
And I drag and move a <element> with the <feature> to another position
Then the <element> is moved to the position correctly
And I press Undo
Then the move operation is undone successfully
And I press Redo
Then the move operation is redone successfully
And I drag and move several <elements> with the <feature> to another position
Then the <elements> are moved to the position correctly
And I press Undo
Then the move operation is undone successfully
And I press Redo
Then the move operation is redone successfully

Examples:
| feature | element | elements |
| comments | row/column | rows/columns |
| format | row/column | rows/columns |
| validity | row/column | rows/columns |
| hyperlink | row/column | rows/columns |
| formula | row/column | rows/columns |
