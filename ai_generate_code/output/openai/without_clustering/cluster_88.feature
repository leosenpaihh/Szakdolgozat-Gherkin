# Cluster: 88
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
Feature: 2D Chart Border Customization

  Background:
    Given a new text document is created
    And the user navigates to the main menu and selects Insert -> Object -> Chart to create a 2D chart

  Scenario: Customize chart wall borders
    When the user double clicks on the chart to open the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    And the user selects a style from the styles drop down combo box
    Then the style should change according to the choice in the blank area of the dialogue
    And the user selects a color from the color drop down combo box
    Then the border color should change according to the choice in the blank area below
    And the user adjusts the border width using the width drop down combo box
    Then the width of the border should increase or reduce accordingly
    And the user sets the transparency value to 0%, 35%, 50%, 75%, and 100%
    Then the border will disappear when using 100%, and will become increasingly vague as the value increases
    And the user repeats the style, color, width, and transparency adjustments several times
    When the user clicks the OK button in the dialogue
    Then all selected styles should apply to the chart successfully
    When the user clicks undo and redo from the edit menu
    Then undo and redo should work correctly

# Source: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html
Feature: Chart Wall Borders Properties

  Background:
    Given I have opened a 2D chart

  Scenario: Cancel changes in Chart Wall dialogue
    When I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I select any style from the styles drop down combo box
    Then the style should change according to the choice
    When I select any color from the color drop down combo box
    Then the color of the border should change according to the choice
    When I adjust the width of the border using the width drop down combo box
    Then the width of the border should increase or reduce
    When I set the value for transparency to 0%, 35%, 50%, 75%, and 100%
    Then the border should disappear when using 100%
    And the border should become increasingly vague as the value increases
    When I repeat the adjustments for style, color, width, and transparency several times
    Then the changes should be saved
    When I click on the CANCEL button from the dialogue
    Then all selected styles should NOT apply to the chart
    When I click undo and redo from the edit menu
    Then undo and redo should work correctly

