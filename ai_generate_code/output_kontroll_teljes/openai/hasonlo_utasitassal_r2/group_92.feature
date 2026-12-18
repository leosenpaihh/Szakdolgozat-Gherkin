# Csoport: 92
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-260_Drag_and_move_data_from_row_column_header_bar_-_Pivot_table_not_affected.html

Feature: Drag and Move Data

  Background:
    Given the application is launched
    And a SC document is created

  Scenario Outline: Moving rows/columns
    When input data into cells
    And select the data and create a chart
    Then verify the chart is created correctly
    When drag and move some rows/columns <position>
    Then verify the selected rows/columns are moved to the position correctly

  Examples:
    | position                                          |
    | inside the data range                            |
    | outside the data range                           |

  Scenario: Conditional Formatting
    Given the application is launched
    And a SC document is created
    When input data into cells
    And click Layout-)Style List and create some styles
    Then verify all customize styles are created
    When select the data and apply different styles according to different conditions
    Then verify conditional formatting works correctly
    When drag and move several rows/columns with the format to the position <position>
    Then verify the selected rows/columns are moved to the position correctly

  Examples:
    | position                                          |
    | inside the range                                 |
    | outside the range                                |

  Scenario: Pivot Table
    Given the application is launched
    And a SC document is created
    When input data into cells
    And select the data and create a Pivot table
    Then verify the Pivot table works correctly
    When drag and move several rows/columns to the position inside the Pivot table
    Then verify the selected rows/columns are moved to the position correctly
    When refresh the Pivot table
    Then verify the Pivot table is refreshed and not affected by the rows/columns
    When drag and move several rows/columns to the data
    Then verify the selected rows/columns are moved to the position correctly
    When refresh the Pivot table
    Then verify the Pivot table is refreshed and is updated with new inserted data
