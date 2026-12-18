# Csoport: 92
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Drag and Move Data in Spreadsheet Application

  Background:
    Given the application is launched and a spreadsheet document is created
  
  Scenario: Chart updated correctly after moving data
    When I input data into cells
    And I select the data and create a chart
    Then the chart is created correctly
    When I drag and move some rows/columns into the data range
    Then verify the selected rows/columns are moved to the position correctly
    When I drag and move some rows/columns in the data range to another position inside the data range
    Then verify the selected rows/columns are moved to the position correctly
    When I drag and move some rows/columns in the data range to another position outside the data range
    Then verify the selected rows/columns are moved to the position correctly

  Scenario: Conditional formatting not lost after moving data
    When I input data into cells
    And I click Layout->Style List and create some styles
    Then verify all customized styles are created
    When I select the data and click Layout->Cell Formatting Conditions and apply different styles according to different conditions
    Then verify conditional formatting works correctly
    When I drag and move several rows/columns with the format to the position inside the range which is applied the conditional formatting
    Then verify the selected rows/columns are moved to the position correctly
    When I drag and move several rows/columns with the format to the position outside the range which is applied the conditional formatting
    Then verify the selected rows/columns are moved to the position correctly

  Scenario: Pivot table not affected after moving data
    When I input data into cells
    And I select the data and create a Pivot table
    Then the Pivot table works correctly
    When I drag and move several rows/columns to the position inside the Pivot table
    Then verify the selected rows/columns are moved to the position correctly
    When I refresh the Pivot table
    Then the Pivot table is refreshed and not affected by the rows/columns
    When I drag and move several rows/columns to the data in step 2
    Then verify the selected rows/columns are moved to the position correctly
    When I refresh the Pivot table
    Then the Pivot table is refreshed and is updated with new inserted data
