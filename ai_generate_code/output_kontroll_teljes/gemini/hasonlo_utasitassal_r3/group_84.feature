# Csoport: 84
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html

Feature: Drag and move data via row or column header

Background:
Given I launch the application and create a spreadsheet document
And I input data into the cells

Scenario Outline: Move rows or columns with specific attributes
Given I have applied <attribute> to the cells
When I drag and move <selection_type> to another position
Then the <selection_type> should be moved to the new position correctly
When I press Ctrl+Z
Then the move operation is undone successfully
When I press Ctrl+Y
Then the move operation is redone successfully

Examples:
| attribute | selection_type |
| comments | a row/column |
| comments | several rows/columns |
| format | a row/column |
| format | several rows/columns |
| data validity | a row/column |
| data validity | several rows/columns |
| hyperlinks | a row or column |
| hyperlinks | some rows or columns |
| formulas | a row/column |
| formulas | several rows/columns |
