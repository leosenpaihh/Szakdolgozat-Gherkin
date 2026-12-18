# Csoport: 92
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Drag and Move Data Functionality

  Background: 
    Given I launch the application and create a sc document
    Then SC document is created

  Scenario Outline: Drag and move rows/columns
    When I input data into cells
    And I select the data and create a chart
    Then the chart is created correctly
    When I drag and move some rows/columns into the data range
    Then I verify the selected rows/columns are moved to the position correctly
    When I drag and move some rows/columns in the data range to another position inside the data range
    Then I verify the selected rows/columns are moved to the position correctly
    When I drag and move some rows/columns in the data range to another position outside the data range
    Then I verify the selected rows/columns are moved to the position correctly

  Examples:
    | Test Case ID                       |
    | AOOTest-255_Drag_and_move_data... |

  Scenario Outline: Conditional formatting not lost
    When I click Layout-)Style List and create some styles
    Then I verify all customize styles are created
    When I select the data and apply different styles according to different conditions
    Then I verify conditional formatting works correctly
    When I drag and move several rows/columns with the format to the position inside the range with conditional formatting
    Then I verify the selected rows/columns are moved to the position correctly
    When I drag and move several rows/columns with the format to the position outside the range with conditional formatting
    Then I verify the selected rows/columns are moved to the position correctly

  Examples:
    | Test Case ID                       |
    | AOOTest-257_Drag_and_move_data... |

  Scenario Outline: Pivot table not affected
    When I select the data and create a Pivot table
    Then the Pivot table works correctly
    When I drag and move several rows/columns to the position inside Pivot table
    Then I verify the selected rows/columns are moved to the position correctly
    When I refresh the Pivot table
    Then the Pivot table is refreshed and not affected by the rows/columns
    When I drag and move several rows/columns to the data
    Then I verify the selected rows/columns are moved to the position correctly
    When I refresh the Pivot table
    Then the Pivot table is refreshed and is updated with new inserted data

  Examples:
    | Test Case ID                       |
    | AOOTest-260_Drag_and_move_data... |
