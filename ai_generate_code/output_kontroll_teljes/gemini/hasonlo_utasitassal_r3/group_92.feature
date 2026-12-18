# Csoport: 92
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Drag and move data via row and column header bars

Background:
Given I have launched the application
And I have created a spreadsheet document
And I have input data into cells

Scenario Outline: Drag and move data updates charts correctly
Given I have created a chart from the data
When I drag and move rows or columns <position_type> the data range
Then the selected rows or columns are moved to the position correctly
And the chart is updated correctly

Examples:
| position_type |
| inside |
| inside to another position |
| outside |

Scenario Outline: Drag and move data preserves conditional formatting
Given I have created custom styles
And I have applied conditional formatting to the data using these styles
When I drag and move rows or columns with format to the position <position_type> the applied range
Then the selected rows or columns are moved to the position correctly

Examples:
| position_type |
| inside |
| outside |

Scenario Outline: Drag and move data affects Pivot tables correctly
Given I have created a Pivot table from the data
When I drag and move rows or columns <move_location>
Then the selected rows or columns are moved to the position correctly
And I refresh the Pivot table
Then the Pivot table is <result_state>

Examples:
| move_location | result_state |
| to the position inside Pivot table | refreshed and not affected by the rows or columns |
| to the data range | refreshed and updated with new inserted data |
