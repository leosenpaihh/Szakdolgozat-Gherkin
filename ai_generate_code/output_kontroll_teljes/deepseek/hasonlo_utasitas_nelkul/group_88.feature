# Csoport: 88
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html

Feature: Writer 2D Chart Chart Wall Borders Tab

  Background:
    Given a new Text Document is created
    And a 2D chart is inserted via main menu Insert > Object > Chart
    And the Chart Wall dialogue is opened by double-clicking on the chart
    And the Borders tab is selected

  Scenario: Confirm border settings via context menu with OK
    Given the Chart Wall dialogue is displayed
    When any one style is selected from the styles drop down combo box
    Then the style should change in the blank area according to the choice
    When any color is selected from the color drop down combo box
    Then the border color should change in the blank area according to the choice
    When the up/down arrow in the width drop down combo box is clicked to increase or reduce the border width
    Then the width of the border should increase or reduce accordingly
    When the transparency value is set to 0%, 35%, 50%, 75%, and 100%
    Then the border should disappear at 100%
    And the border should become increasingly vague as the value increases
    When steps 4 through 7 are repeated several times
    Then the results should be saved as above
    When the OK button is clicked
    Then all selected styles should apply to the chart successfully
    When undo and redo are clicked from the edit menu
    Then undo and redo should work correctly

  Scenario: Cancel border settings via context menu
    Given the Chart Wall dialogue is displayed
    When any one style is selected from the styles drop down combo box
    Then the style should change in the blank area according to the choice
    When any color is selected from the color drop down combo box
    Then the border color should change in the blank area according to the choice
    When the up/down arrow in the width drop down combo box is clicked to increase or reduce the border width
    Then the width of the border should increase or reduce accordingly
    When the transparency value is set to 0%, 35%, 50%, 75%, and 100%
    Then the border should disappear at 100%
    And the border should become increasingly vague as the value increases
    When steps 4 through 7 are repeated several times
    Then the results should be saved as above
    When the CANCEL button is clicked
    Then all selected styles should NOT apply to the chart
    When undo and redo are clicked from the edit menu
    Then undo and redo should work correctly
