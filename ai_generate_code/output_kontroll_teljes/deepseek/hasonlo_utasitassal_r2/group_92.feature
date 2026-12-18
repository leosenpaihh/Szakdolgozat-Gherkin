# Csoport: 92
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Drag and move data from row/column header bar

  Scenario: Chart is updated correctly when dragging and moving rows/columns
    Given the application is launched and a sc document is created
    And data is entered into cells
    When the data is selected and a chart is created
    Then the chart is created correctly
    When some rows and columns are dragged and moved into the data range
    Then the selected rows and columns are moved to the position correctly
    When some rows and columns in the data range are dragged and moved to another position inside the data range
    Then the selected rows and columns are moved to the position correctly
    When some rows and columns in the data range are dragged and moved to another position outside the data range
    Then the selected rows and columns are moved to the position correctly

  Scenario: Conditional formatting is not lost when dragging and moving rows/columns
    Given the application is launched and a sc document is created
    And data is entered into cells
    When Layout-Style List is clicked and some styles are created
    Then all custom styles are created
    When the data from step 2 is selected and Layout-Cell Formatting Conditions is clicked and different styles are applied according to different conditions
    Then conditional formatting works correctly
    When several rows and columns with the format are dragged and moved to a position inside the range applied with conditional formatting
    Then the selected rows and columns are moved to the position correctly
    When several rows and columns with the format are dragged and moved to a position outside the range applied with conditional formatting
    Then the selected rows and columns are moved to the position correctly

  Scenario: Pivot table is not affected when dragging and moving rows/columns
    Given the application is launched and a sc document is created
    And data is entered into cells
    When the data is selected and a pivot table is created
    Then the pivot table works correctly
    When several rows and columns are dragged and moved to a position inside the pivot table
    Then the selected rows and columns are moved to the position correctly
    When the pivot table is refreshed
    Then the pivot table is refreshed and not affected by the rows and columns
    When several rows and columns are dragged and moved to the data from step 2
    Then the selected rows and columns are moved to the position correctly
    When the pivot table is refreshed
    Then the pivot table is refreshed and is updated with new inserted data
