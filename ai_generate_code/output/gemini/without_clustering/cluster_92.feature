# Cluster: 92
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
Feature: Drag and move data from row or column header bar

  Background:
    Given I launch the application
    And I create a new spreadsheet document

  Scenario: Drag and move data from row or column header bar
    Given I input data into cells
    And I select the data
    And I create a chart
    When I drag and move rows or columns into the data range
    Then the selected rows or columns are moved to the position correctly
    And the chart is updated correctly
    When I drag and move rows or columns in the data range to another position inside the data range
    Then the selected rows or columns are moved to the position correctly
    And the chart is updated correctly
    When I drag and move rows or columns in the data range to another position outside the data range
    Then the selected rows or columns are moved to the position correctly
    And the chart is updated correctly

# Source: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
Feature: Drag and move data from row/column header bar while maintaining conditional formatting

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data is input into cells
    And all customized styles are created via Layout-Style List
    And conditional formatting is applied to a range of cells using the created styles

  Scenario Outline: Move rows or columns with conditional formatting
    When I drag and move rows or columns with formatting to a position <location> the conditional formatting range
    Then the selected rows or columns are moved to the position correctly
    And the conditional formatting is not lost

    Examples:
      | location |
      | inside   |
      | outside  |

# Source: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html
Feature: Drag and move data from row column header bar and verify pivot table behavior

  Scenario: Drag and move data from row column header bar does not affect Pivot table
    Given I launch the application and create a spreadsheet document
    And I input data into cells
    And I select the data and create a Pivot table
    When I drag and move several rows or columns to a position inside the Pivot table
    Then the selected rows or columns are moved to the position correctly
    And I refresh the Pivot table
    And the Pivot table is refreshed and is not affected by the rows or columns
    When I drag and move several rows or columns to the data input in the spreadsheet
    Then the selected rows or columns are moved to the position correctly
    And I refresh the Pivot table
    And the Pivot table is refreshed and is updated with the new inserted data

