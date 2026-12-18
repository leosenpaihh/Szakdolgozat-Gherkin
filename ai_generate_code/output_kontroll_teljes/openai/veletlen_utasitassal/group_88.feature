# Csoport: 88
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html

Feature: Chart Legend Position and Size Adjustment

  Background:
    Given a new text document is created
    And a chart is created in the document
    And the legend inside the chart is selected

  Scenario Outline: Adjust the chart legend position and size
    When right-clicking on the legend
    Then the item 'Position and Size...' should be in the pop-up context menu
    When choosing the item 'Position and Size...'
    Then the 'Position and Size' dialog should be created correctly
    When changing the selected point in 'Base Point' to <base_point>
    Then the value inside spin box 'Position Y' should change to <value_y>
    When changing the value inside spin box 'Position Y' to <spin_y> and leave focus
    Then the value inside spin box 'Position Y' should be <expected_y>
    When changing the value inside spin box 'Position X' to <spin_x> and leave focus
    Then the value inside spin box 'Position X' should be <expected_x>
    When pressing the 'Cancel' push button
    Then the dialog should close correctly

  Examples:
    | base_point       | value_y | spin_y | expected_y | spin_x | expected_x |
    | bottom-left      | 0.62    | 100     | 3.23       | 100     | 5.90       |
    | middle-center     | 0.31    | 0      | 0.31        | 0      | 0.81       |

Feature: Adjust Chart Type to XY Scatter

  Background:
    Given the application is launched
    And a spreadsheet document is created with data

  Scenario Outline: Change chart type to XY(Scatter)
    When selecting a range from the data then clicking Insert -> Chart
    And clicking the Finish button
    And double-clicking the chart to enter chart edit mode
    Then clicking Layout -> Chart Type
    Then the Chart Type dialog should pop up
    When checking 'XY(Scatter)' in the left panel
    Then the XY(Scatter) type should be displayed in the right panel
    When selecting one type in the type list
    Then the chart should change to the selected XY(Scatter) type
    When checking the option 'Smooth lines' then clicking button Properties
    Then the Smooth Lines dialog should pop up
    When checking 'Cubic spline' or 'B-Spline' and adjusting Resolution and Data points order then clicking OK
    Then the smooth lines properties should be saved
    When checking or unchecking the option 'Sort by X values'
    Then the chart should change to the setting
    When clicking OK
    And saving and closing the document then reopening it
    Then the chart setting should not be lost

  Examples:
    |                         |
    | Expected result         |
    |                         |
