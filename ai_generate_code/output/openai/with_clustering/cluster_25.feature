# Cluster: 25
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Chart Wall Transparency Tab

  Background:
    Given a new text document is created
    When the user goes to the main menu and selects Insert -> Object -> Chart
    And creates a 2D chart
    And double clicks on the chart to trigger the Chart Wall dialogue

  Scenario Outline: Modify transparency settings and verify changes
    Given the Chart Wall dialogue is open
    When the user goes to the Area tab and selects a color from the drop-down combo box from Fill
    And navigates to the Transparency tab
    And selects no transparency
    Then verify no transparency is applied for the selected color
    When the user selects the transparency radio box and changes its value by up/down arrow from 0% to 100%
    Then verify the color becomes increasingly transparent as the value increases
    And when the value is 100%, it becomes a blank area
    When the user selects the gradient radio button and changes the type, CenterX, CenterY, Angle, Border, Start Value, and End Value for the area
    Then verify the style changes accordingly
    When the user repeats this process for Gradient, Hatching, and Bitmap
    Then verify the styles change accordingly
    When the user clicks on the "<button>" button
    Then "<changes>" are applied correctly
    When the user clicks undo/redo from the edit menu
    Then verify the undo and redo works correctly

  Examples:
    | button | changes                     |
    | CANCEL | NO changes                  |
    | OK     | All the changes              |