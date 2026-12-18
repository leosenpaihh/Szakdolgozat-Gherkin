# Csoport: 25
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: Chart Wall Transparency Tab

  Background:
    Given a new text document

  Scenario: Cancel changes in the Chart Wall Transparency Tab
    When I go to the main menu and select Insert -> Object -> Chart and create a 2D chart
    And I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I go to the Area tab and select a color from the drop-down combo box from Fill
    And I go to the Transparency tab
    When I select no transparency
    Then no transparency is applied for the selected color
    When I select the transparency radio box and change its value by up/down arrow from 0% to 100%
    Then the color will become increasingly transparent as the value increases
    And when the value is 100%, it becomes a blank area
    When I select the gradient radio button and change the type, CenterX CenterY, Angle, Border, Start Value and End Value for the area
    Then the style will change accordingly
    When I repeat the previous steps for Gradient
    And I repeat the previous steps for Hatching
    And I repeat the previous steps for Bitmap
    When I click on the CANCEL button of the dialogue
    Then no changes are applied
    When I click undo/redo from the edit menu
    Then undo and redo works correctly

  Scenario: Apply changes in the Chart Wall Transparency Tab
    When I go to the main menu and select Insert -> Object -> Chart and create a 2D chart
    And I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I go to the Area tab and select a color from the drop-down combo box from Fill
    And I go to the Transparency tab
    When I select no transparency
    Then no transparency is applied for the selected color
    When I select the transparency radio box and change its value by up/down arrow from 0% to 100%
    Then the color will become increasingly transparent as the value increases
    And when the value is 100%, it becomes a blank area
    When I select the gradient radio button and change the type, CenterX CenterY, Angle, Border, Start Value and End Value for the area
    Then the style will change accordingly
    When I repeat the previous steps for Gradient
    And I repeat the previous steps for Hatching
    And I repeat the previous steps for Bitmap
    When I click on the OK button of the dialogue
    Then all the changes are applied correctly
    When I click undo/redo from the edit menu
    Then undo and redo works correctly
