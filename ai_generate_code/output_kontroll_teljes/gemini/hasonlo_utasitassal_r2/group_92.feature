# Csoport: 92
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Drag and move data via row and column headers

Background:
Given I have launched the application and created a spreadsheet document
And I have input data into the cells

Scenario Outline: Drag and move data and verify chart updates
Given I have created a chart from the data
When I drag and move the selected rows or columns <position_type> the data range
Then the selected rows or columns are moved to the position correctly
And the chart is updated correctly

Examples:
| position_type |
| inside |
| inside to another position |
| outside |

Scenario Outline: Drag and move data and verify conditional formatting
Given I have created custom styles
And I have applied conditional formatting to the data using these styles
When I drag and move the rows or columns with format to the position <destination_type>
Then the selected rows or columns are moved to the position correctly
And the conditional formatting is not lost

Examples:
| destination_type |
| inside the range |
| outside the range |

Scenario: Drag and move data and verify pivot table integrity
Given I have created a pivot table from the data
When I drag and move several rows or columns to a position inside the pivot table
Then the selected rows or columns are moved to the position correctly
And I refresh the pivot table
And the pivot table is refreshed and not affected by the rows or columns
When I drag and move several rows or columns to the original data range
Then the selected rows or columns are moved to the position correctly
And I refresh the pivot table
And the pivot table is refreshed and updated with the new inserted data
