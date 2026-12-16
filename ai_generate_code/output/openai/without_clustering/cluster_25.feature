# Cluster: 25
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
Feature: Chart Wall Transparency Tab

  Background:
    Given New a Text Document
    When Go to main menu, select Insert-)Object-)Chart and create 2D chart
    And Double click on the chart to trigger the Chart Wall dialogue

  Scenario: Verify transparency settings in Chart Wall
    Then The Chart Wall dialogue should pop out
    When Go to Area tab and select color from drop down combo box from Fill
    And then go to Transparency tab
    When From the Transparency mode, select no transparency
    Then Verify no transparency applied for the selected color
    When Select transparency radio box and change its value by up/down arrow, from 0% to 100%
    Then Verify the color will become increasingly transparent as the value increases
    And when the value is 100%, it becomes a blank area
    When Select gradient radio button and change the type, CenterX CenterY, Angle, Border, Start Value and End Value for the area
    Then Verify the style will change accordingly
    When Repeat step 4 to step 7 for Gradient
    Then The same as above
    When Repeat step 4 to step 7 for Hatching
    Then The same as above
    When Repeat step 4 to step 7 for Bitmap
    Then The same as above
    When Click on the CANCEL button of the dialogue
    Then NO changes apply
    When Click undo/redo from the edit menu
    Then Verify the undo and redo works correctly

# Source: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html
Feature: Chart Wall Transparency Settings

  Background:
    Given a new text document is created
    And a 2D chart is inserted from the main menu

  Scenario: Adjusting chart wall transparency
    When I double click on the chart
    Then the Chart Wall dialogue should pop out
    When I go to the Area tab and select a color from the fill drop down
    And I navigate to the Transparency tab
    When I select no transparency
    Then no transparency should be applied for the selected color
    When I select the transparency radio box and adjust the value from 0% to 100% using the up/down arrow
    Then the color should become increasingly transparent as the value increases
    And when the value is 100%, it should become a blank area
    When I select the gradient radio button and change the type, CenterX, CenterY, Angle, Border, Start Value, and End Value
    Then the style should change accordingly
    When I repeat the previous steps for Gradient
    And I repeat the previous steps for Hatching
    And I repeat the previous steps for Bitmap
    When I click on the OK button of the dialogue
    Then all the changes should apply correctly
    When I click undo from the edit menu
    Then the undo should work correctly
    When I click redo from the edit menu
    Then the redo should work correctly

