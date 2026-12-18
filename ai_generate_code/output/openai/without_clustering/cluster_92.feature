# Cluster: 92
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
Feature: Drag and Move Data in Chart

  Background:
    Given the application is launched and a SC document is created

  Scenario: Create a chart and update data by dragging rows/columns
    When I input data into cells
    And I select the data and create a chart
    Then the chart is created correctly

    When I drag and move some rows/columns into the data range
    Then the selected rows/columns are moved to the position correctly

    When I drag and move some rows/columns in the data range to another position inside the data range
    Then the selected rows/columns are moved to the position correctly

    When I drag and move some rows/columns in the data range to another position outside the data range
    Then the selected rows/columns are moved to the position correctly

# Source: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
Feature: Drag and move data with conditional formatting

  Background:
    Given Launch application and create a sc document
    And Input data into cells
    And Click Layout-)Style List and create some styles
    And Verify all customize styles are created
    And Select the data and click Layout-)Cell Formatting Conditions and apply different styles according to different conditions
    And Verify conditional formatting work correctly

  Scenario: Move rows/columns inside the range with conditional formatting
    When Drag and move several rows/columns with the format to the position inside the range which is applied the conditional formatting
    Then Verify the selected rows/columns are moved to the position correctly

  Scenario: Move rows/columns outside the range with conditional formatting
    When Drag and move several rows/columns with the format to the position outside the range which is applied the conditional formatting
    Then Verify the selected rows/columns are moved to the position correctly

# Source: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html
Feature: Drag and move data in Pivot table

  Background:
    Given the application is launched and a SC document is created

  Scenario: Drag and move data in Pivot table without affecting it
    When I input data into cells
    And I select the data and create a Pivot table
    Then the Pivot table works correctly
    When I drag and move several rows/columns to the position inside the Pivot table
    Then the selected rows/columns are moved to the position correctly
    When I refresh the Pivot table
    Then the Pivot table is refreshed and not affected by the rows/columns

  Scenario: Drag and move data in Pivot table with new inserted data
    When I drag and move several rows/columns to the data in the previous step
    Then the selected rows/columns are moved to the position correctly
    When I refresh the Pivot table
    Then the Pivot table is refreshed and is updated with new inserted data

