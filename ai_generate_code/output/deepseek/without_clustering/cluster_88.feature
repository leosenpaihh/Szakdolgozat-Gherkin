# Cluster: 88
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
Feature: Writer 2D Chart Chart Wall Borders Tab Via Context Menu

Scenario: Verify chart wall border settings through the Borders tab via context menu
Given a new Text Document is created
When I go to the main menu, select Insert - Object - Chart and create a 2D chart
And I double click on the chart to trigger the Chart Wall dialogue and go to the borders tab
Then the Chart Wall dialogue should pop out
When I select any one style from the styles drop down combo box in the line property dialogue
Then the style should change according to the choice in the blank area of the dialogue
When I select any color from the color drop down combo box
Then the border color should change according to the choice in the blank area below
When I click on the up/down arrow in the width drop down combo box to increase or reduce the width for the border
Then the width of the border should increase or reduce
When I set the value for transparency such as 0%, 35%, 50%, 75% and 100%
Then the border should disappear when using 100% and the border should become increasingly vague as the value increases
When I repeat the style, color, width, and transparency steps several times
Then the results should be saved as above
When I click on the OK button from the dialogue
Then all selected styles should apply to the chart successfully
When I click undo and redo from the edit menu
Then undo and redo should work correctly

# Source: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html
Feature: AOOTest-638 Writer 2D Chart ChartWall BordersTab Via ContextMenu Cancel

  Scenario: Change chart wall border settings and cancel
    Given New a Text Document;
    When Go to main menu, select Insert->Object->Chart and create 2D chart;
    And Double click on the chart to trigger the Chart Wall dialogue;
    Then The Chart Wall dialogue should pop out;
    When In the line property dialogue, select any one style from the styles drop down combo box;
    Then In the blank area of the dialogue, verify the style should change according to the choice;
    When In the color drop down combo box, select any color;
    Then From the blank area below, verify the color the border should change according to the choice;
    When In the width drop down combo box, click on the up/down arrow to increase/reduce the width for the border;
    Then Verify the width of the border will increase or reduce;
    When Set the value for transparency, such as 0%,35%,50%,75% and 100%;
    Then Verify the border will disappear when using 100%, and the border will become increasingly vague as the value increase;
    When Repeat the step4 to step7 several times.;
    Then The save as above;
    When Click on the CANCEL button from the dialogue;
    Then Verify all selected styles will NOT apply to the chart;
    When Click undo and redo from the edit menu;
    Then Verify undo and redo work correctly;

