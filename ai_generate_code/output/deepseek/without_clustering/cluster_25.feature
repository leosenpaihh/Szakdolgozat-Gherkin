# Cluster: 25
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
Feature: Writer 2D Chart Chart Wall Transparency Tab via Context Menu Cancel

  Scenario: Verify chart wall transparency settings and cancel behavior
    Given a new Text Document is created
    When the user goes to the main menu and selects Insert-Object-Chart and creates a 2D chart
    And the user double-clicks on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When the user goes to the Area tab and selects a color from the drop-down combo box from Fill
    And the user goes to the Transparency tab
    And the user selects no transparency from the Transparency mode
    Then no transparency should be applied for the selected color
    When the user selects the transparency radio box and changes its value by up/down arrow from 0% to 100%
    Then the color should become increasingly transparent as the value increases
    And when the value is 100%, it should become a blank area
    When the user selects the gradient radio button and changes the type, CenterX, CenterY, Angle, Border, Start Value and End Value for the area
    Then the style should change accordingly
    When the user repeats step 4 to step 7 for Gradient
    Then the same behavior should be observed
    When the user repeats step 4 to step 7 for Hatching
    Then the same behavior should be observed
    When the user repeats step 4 to step 7 for Bitmap
    Then the same behavior should be observed
    When the user clicks on the CANCEL button of the dialogue
    Then no changes should be applied
    When the user clicks undo/redo from the edit menu
    Then the undo and redo should work correctly

# Source: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html
Feature: Writer 2D Chart Chart Wall Transparency Tab Via Context Menu
  Scenario: Verify transparency settings for 2D chart wall through context menu
    Given a new Text Document is created
    When the user goes to the main menu, selects Insert - Object - Chart and creates a 2D chart
    And the user double-clicks on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When the user goes to the Area tab and selects a color from the drop-down combo box in Fill
    And the user goes to the Transparency tab
    And the user selects no transparency from the Transparency mode
    Then no transparency should be applied for the selected color
    When the user selects the transparency radio box and changes its value by up/down arrow from 0% to 100%
    Then the color should become increasingly transparent as the value increases
    And when the value is 100%, the area should become blank
    When the user selects the gradient radio button and changes the type, CenterX, CenterY, Angle, Border, Start Value and End Value for the area
    Then the style should change accordingly
    When the user repeats step 4 to step 7 for Gradient
    Then the same behavior should be observed as above
    When the user repeats step 4 to step 7 for Hatching
    Then the same behavior should be observed as above
    When the user repeats step 4 to step 7 for Bitmap
    Then the same behavior should be observed as above
    When the user clicks on the OK button of the dialogue
    Then all the changes should apply correctly
    When the user clicks undo/redo from the edit menu
    Then the undo and redo should work correctly
    And the test importance should be Manual

