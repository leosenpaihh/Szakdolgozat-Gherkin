# Csoport: 84
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html

Feature: Drag and move data in spreadsheet

Background:
Given I have launched the application and created a spreadsheet document

Scenario Outline: Drag and move row or column without losing cell attributes
Given I have input data and added "<attribute_type>" to the cells
When I drag and move a selection of <selection_size> to another position
Then the selected <selection_size> is moved to the position correctly
And I perform an Undo operation
Then the move operation is undone successfully
And I perform a Redo operation
Then the move operation is redone successfully

Examples:
| attribute_type | selection_size |
| Comments       | row/column     |
| Comments       | rows/columns   |
| format         | row/column     |
| format         | rows/columns   |
| validity       | row/column     |
| validity       | rows/columns   |
| hyperlink      | row/column     |
| hyperlink      | rows/columns   |
| formula        | row/column     |
| formula        | rows/columns   |
