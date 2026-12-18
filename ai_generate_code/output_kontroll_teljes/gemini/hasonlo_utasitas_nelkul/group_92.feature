# Csoport: 92
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Drag and move data from row column header bar

  Background:
    Given I launch the application
    And I create a spreadsheet document

  Scenario: Drag and move data from row column header bar - chart updated correctly
    Given I input data into cells
    And I select the data and create a chart
    When I drag and move rows or columns into the data range
    Then the selected rows or columns are moved to the position correctly
    When I drag and move rows or columns to another position inside the data range
    Then the selected rows or columns are moved to the position correctly
    When I drag and move rows or columns to a position outside the data range
    Then the selected rows or columns are moved to the position correctly

  Scenario: Drag and move data from row column header bar - conditional formatting not lost
    Given I input data into cells
    And I create customize styles in the style list
    And I apply conditional formatting to the selected data
    When I drag and move rows or columns with the format to a position inside the conditional formatting range
    Then the selected rows or columns are moved to the position correctly
    When I drag and move rows or columns with the format to a position outside the conditional formatting range
    Then the selected rows or columns are moved to the position correctly

  Scenario: Drag and move data from row column header bar - Pivot table not affected
    Given I input data into cells
    And I create a Pivot table from the data
    When I drag and move rows or columns to the position inside the Pivot table
    Then the selected rows or columns are moved to the position correctly
    And I refresh the Pivot table
    And the Pivot table is refreshed and not affected
    When I drag and move rows or columns to the original data range
    Then the selected rows or columns are moved to the position correctly
    And I refresh the Pivot table
    Then the Pivot table is refreshed and updated with new data
