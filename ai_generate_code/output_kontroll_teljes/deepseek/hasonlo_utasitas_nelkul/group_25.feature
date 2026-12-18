# Csoport: 25
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: Writer 2D Chart Chart Wall Transparency Tab

  Scenario: Cancel changes in Chart Wall Transparency tab via context menu
    Given a new text document is created
    When the main menu is used to insert an object chart and create a 2D chart
    And the chart is double-clicked to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When the Area tab is opened and a color is selected from the Fill drop down combo box
    And the Transparency tab is opened
    And no transparency is selected from the Transparency mode
    Then no transparency is applied for the selected color
    When the transparency radio box is selected and its value is changed by up/down arrow from 0% to 100%
    Then the color becomes increasingly transparent as the value increases and at 100% it becomes a blank area
    When the gradient radio button is selected and the type, CenterX, CenterY, Angle, Border, Start Value and End Value are changed for the area
    Then the style changes accordingly
    When steps 4 to 7 are repeated for Gradient
    Then the same as above
    When steps 4 to 7 are repeated for Hatching
    Then the same as above
    When steps 4 to 7 are repeated for Bitmap
    Then the same as above
    When the CANCEL button of the dialogue is clicked
    Then no changes are applied
    When undo/redo is clicked from the edit menu
    Then the undo and redo works correctly

  Scenario: Confirm changes in Chart Wall Transparency tab via context menu
    Given a new text document is created
    When the main menu is used to insert an object chart and create a 2D chart
    And the chart is double-clicked to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When the Area tab is opened and a color is selected from the Fill drop down combo box
    And the Transparency tab is opened
    And no transparency is selected from the Transparency mode
    Then no transparency is applied for the selected color
    When the transparency radio box is selected and its value is changed by up/down arrow from 0% to 100%
    Then the color becomes increasingly transparent as the value increases and at 100% it becomes a blank area
    When the gradient radio button is selected and the type, CenterX, CenterY, Angle, Border, Start Value and End Value are changed for the area
    Then the style changes accordingly
    When steps 4 to 7 are repeated for Gradient
    Then the same as above
    When steps 4 to 7 are repeated for Hatching
    Then the same as above
    When steps 4 to 7 are repeated for Bitmap
    Then the same as above
    When the OK button of the dialogue is clicked
    Then all the changes are applied correctly
    When undo/redo is clicked from the edit menu
    Then the undo and redo works correctly
