# Csoport: 25
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html

Feature: Chart Position and Size AutoFit

  Scenario Outline: Adjusting chart position and size
    Given I create a new text document
    And I create a chart in the new document
    And I select the Wall inside the chart
    When I right click on the Wall
    Then I should see the item 'Position and Size...' in the context menu
    When I choose the item 'Position and Size...'
    Then the 'Position and Size' dialog should be created correctly
    When I change the selected point in 'Base Point' in group 'Position' to <base_point_1>
    And I change the value inside spin box 'Position Y' to <position_y_1> and leave focus
    Then the value inside spin box 'Position Y' should change to <result_y_1>
    And I change the value inside spin box 'Position X' to <position_x_1> and leave focus
    Then the value inside spin box 'Position X' should change to <result_x_1>
    When I change the selected point in 'Base Point' in group 'Position' to <base_point_2>
    Then the value inside spin box 'Position Y' should change to <result_y_2>
    And I change the value inside spin box 'Position Y' to <position_y_2> and leave focus
    Then the value inside spin box 'Position Y' should change to <result_y_3>
    And I change the value inside spin box 'Position X' to <position_x_2> and leave focus
    Then the value inside spin box 'Position X' should change to <result_x_2>
    When I change the selected point in 'Base Point' in group 'Size' to <base_point_size>
    And I change the value inside spin box 'Width' to <width_1> and leave focus
    Then the value inside spin box 'Width' should change to <result_width_1>
    And I change the value inside spin box 'Height' to <height_1> and leave focus
    Then the value inside spin box 'Height' should change to <result_height_1>
    And I un-check the checkbox 'Keep ratio'
    And I change the value inside spin box 'Width' to <width_2> and leave focus
    Then the value inside spin box 'Width' should change to <result_width_2>
    And I change the value inside spin box 'Height' to <height_2> and leave focus
    Then the value inside spin box 'Height' should change to <result_height_2>
    When I press the 'Cancel' push button
    Then the dialog should close correctly

  Examples:
    | base_point_1         | position_y_1 | result_y_1 | position_x_1 | result_x_1 | base_point_2         | result_y_2 | position_y_2 | result_y_3 | position_x_2 | result_x_2 | base_point_size     | width_1 | result_width_1 | height_1 | result_height_1 | width_2 | result_width_2 | height_2 | result_height_2 |
    | bottom-left          | '0.0'        | '0.62'     | '0.0'        | '0.81'     | middle-center         | '0.31'     | '100.0'      | '3.23'     | '100.0'      | '5.90'     | bottom-left        | '0.0'   | '0.01'         | '0.0'    | '0.02'         | '100.0'  | '5.71'         | '100.0'  | '5.19'          |

Feature: Create Column Chart in Writer Using Existing Data

  Scenario: Using existing data to create a column chart
    Given I launch AOO and create a text document
    When I create a table
    And I select the table and click menu 'Insert->Object->Chart'
    Then the 'Chart Wizard' dialog should popup
    When I modify the data in the table
    Then the chart should refresh correctly
