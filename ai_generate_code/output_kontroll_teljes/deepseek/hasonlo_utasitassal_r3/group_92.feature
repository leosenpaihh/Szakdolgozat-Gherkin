# Csoport: 92
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Drag and move data from row and column header bar

  Background:
    Given the application is launched and a sc document is created
    And data is input into cells

  Scenario: Chart is updated correctly after dragging and moving rows and columns
    Given the data is selected and a chart is created
    When some rows and columns are dragged and moved into the data range
    Then the selected rows and columns are moved to the position correctly
    When some rows and columns in the data range are dragged and moved to another position inside the data range
    Then the selected rows and columns are moved to the position correctly
    When some rows and columns in the data range are dragged and moved to another position outside the data range
    Then the selected rows and columns are moved to the position correctly

  Scenario: Conditional formatting is not lost after dragging and moving rows and columns
    Given the Layout Style List is clicked and some styles are created
    And the data is selected and Layout Cell Formatting Conditions is clicked with different styles applied according to different conditions
    When several rows and columns with the format are dragged and moved to the position inside the range which is applied the conditional formatting
    Then the selected rows and columns are moved to the position correctly
    When several rows and columns with the format are dragged and moved to the position outside the range which is applied the conditional formatting
    Then the selected rows and columns are moved to the position correctly

  Scenario: Pivot table is not affected after dragging and moving rows and columns
    Given the data is selected and a Pivot table is created
    When several rows and columns are dragged and moved to the position inside the Pivot table
    Then the selected rows and columns are moved to the position correctly
    When the Pivot table is refreshed
    Then the Pivot table is refreshed and not affected by the rows and columns
    When several rows and columns are dragged and moved to the data in step2
    Then the selected rows and columns are moved to the position correctly
    When the Pivot table is refreshed
    Then the Pivot table is refreshed and is updated with new inserted data
