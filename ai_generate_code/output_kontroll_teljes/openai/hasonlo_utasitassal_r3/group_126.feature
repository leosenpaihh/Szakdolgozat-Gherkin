# Csoport: 126
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html

Feature: Chart Position and Size Adjustment

  Background: 
    Given a new text document is created
    And a chart of any type is created in the new document

  Scenario Outline: Adjusting Position and Size in Chart
    Given <element> is selected inside the chart
    When right click on <element>
    And choose the item 'Position and Size...'
    Then the 'Position and Size' dialog is created correctly
    And change the selected point in 'Base Point' to <base_point>
    And change value inside spin box 'Position Y' to <position_y_value> and leave focus
    Then the value inside spin box 'Position Y' changed to <position_y_result>
    And change value inside spin box 'Position X' to <position_x_value> and leave focus
    Then the value inside spin box 'Position X' changed to <position_x_result>
    And change the selected point in 'Base Point' to <base_point_middle>
    Then the value inside spin box 'Position Y' changed to <position_y_middle_result>
    And change value inside spin box 'Position Y' to <position_y_final> and leave focus
    Then the value inside spin box 'Position Y' changed to <position_y_final_result>
    And change value inside spin box 'Position X' to <position_x_final> and leave focus
    Then the value inside spin box 'Position X' changed to <position_x_final_result>
    And press the 'Cancel' push button
    Then the dialog closed correctly

  Examples:
    | element      | base_point          | position_y_value | position_y_result | position_x_value | position_x_result | base_point_middle | position_y_middle_result | position_y_final | position_y_final_result | position_x_final | position_x_final_result |
    | Legend       | bottom-left         | 0                | 0.62             | 0                | 0.81              | middle-center      | 0.31                    | 100              | 3.23                  | 100              | 5.90                   |
    | Wall         | bottom-left         | 0                | 0.62             | 0                | 0.81              | middle-center      | 0.31                    | 100              | 3.23                  | 100              | 5.90                   |
    | Wall Size    | bottom-left         | 0                | 0.01             | 0                | 0.02              | bottom-left        | 0.02                    | 100              | 5.71                  | 100              | 5.19                   |
