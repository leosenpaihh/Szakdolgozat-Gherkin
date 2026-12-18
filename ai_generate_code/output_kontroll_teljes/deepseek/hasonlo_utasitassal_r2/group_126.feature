# Csoport: 126
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html

Feature: Writer Chart Position and Size AutoFit

  Background:
    Given a new Text Document is created
    And a chart with any type is created in the new document

  Scenario Outline: Writer Chart Legend Position and Size AutoFit
    Given the legend inside the new created chart is selected
    When right clicking on the legend
    Then the item 'Position and Size...' is inside the pop up context menu
    When choosing the item 'Position and Size...'
    Then the 'Position and Size' dialog is created correctly
    When changing the selected point in 'Base Point' to the '<base_point_1>'
    And changing the value inside spin box 'Position Y' to '<value_y_1>' and leaving focus from said spin box
    Then the value inside spin box 'Position Y' is changed to '<expected_y_1>'
    When changing the value inside spin box 'Position X' to '<value_x_1>' and leaving focus from said spin box
    Then the value inside spin box 'Position X' is changed to '<expected_x_1>'
    When changing the selected point in 'Base Point' to the '<base_point_2>'
    Then the value inside spin box 'Position Y' is changed to '<expected_y_2>'
    When changing the value inside spin box 'Position Y' to '<value_y_2>' and leaving focus from said spin box
    Then the value inside spin box 'Position Y' is changed to '<expected_y_3>'
    When changing the value inside spin box 'Position X' to '<value_x_2>' and leaving focus from said spin box
    Then the value inside spin box 'Position X' is changed to '<expected_x_2>'
    When pressing the 'Cancel' push button
    Then the dialog is closed correctly

    Examples:
      | base_point_1 | value_y_1 | expected_y_1 | value_x_1 | expected_x_1 | base_point_2  | expected_y_2 | value_y_2 | expected_y_3 | value_x_2 | expected_x_2 |
      | bottom-left  | 0         | 0.62         | 0         | 0.81         | middle-center | 0.31         | 100       | 3.23         | 100       | 5.90         |

  Scenario Outline: Writer Chart Wall Position and Size AutoFit
    Given the Wall inside the new created chart is selected
    When right clicking on the Wall
    Then the item 'Position and Size...' is inside the pop up context menu
    When choosing the item 'Position and Size...'
    Then the 'Position and Size' dialog is created correctly
    When changing the selected point in 'Base Point' in group 'Position' to the '<base_point_1>'
    And changing the value inside spin box 'Position Y' to '<value_y_1>' and leaving focus from said spin box
    Then the value inside spin box 'Position Y' is changed to '<expected_y_1>'
    When changing the value inside spin box 'Position X' to '<value_x_1>' and leaving focus from said spin box
    Then the value inside spin box 'Position X' is changed to '<expected_x_1>'
    When changing the selected point in 'Base Point' in group 'Position' to the '<base_point_2>'
    Then the value inside spin box 'Position Y' is changed to '<expected_y_2>'
    When changing the value inside spin box 'Position Y' to '<value_y_2>' and leaving focus from said spin box
    Then the value inside spin box 'Position Y' is changed to '<expected_y_3>'
    When changing the value inside spin box 'Position X' to '<value_x_2>' and leaving focus from said spin box
    Then the value inside spin box 'Position X' is changed to '<expected_x_2>'
    When changing the selected point in 'Base Point' in group 'Size' to the '<base_point_3>'
    And changing the value inside spin box 'Width' to '<value_width_1>' and leaving focus from said spin box
    Then the value inside spin box 'Width' is changed to '<expected_width_1>'
    When changing the value inside spin box 'Height' to '<value_height_1>' and leaving focus from said spin box
    Then the value inside spin box 'Width' is changed to '<expected_height_1>'
    When un-checking the check box 'Keep ratio'
    And changing the value inside spin box 'Width' to '<value_width_2>' and leaving focus from said spin box
    Then the value inside spin box 'Width' is changed to '<expected_width_2>'
    When changing the value inside spin box 'Height' to '<value_height_2>' and leaving focus from said spin box
    Then the value inside spin box 'Height' is changed to '<expected_height_2>'
    When pressing the 'Cancel' push button
    Then the dialog is closed correctly

    Examples:
      | base_point_1 | value_y_1 | expected_y_1 | value_x_1 | expected_x_1 | base_point_2  | expected_y_2 | value_y_2 | expected_y_3 | value_x_2 | expected_x_2 | base_point_3 | value_width_1 | expected_width_1 | value_height_1 | expected_height_1 | value_width_2 | expected_width_2 | value_height_2 | expected_height_2 |
      | bottom-left  | 0         | 0.62         | 0         | 0.81         | middle-center | 0.31         | 100       | 3.23         | 100       | 5.90         | bottom-left  | 0             | 0.01             | 0              | 0.02              | 100           | 5.71             | 100            | 5.19             |
