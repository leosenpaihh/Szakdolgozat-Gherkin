# Csoport: 88
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html

Feature: Writer 2D Chart Chart Wall Borders Tab

  Scenario: Apply border styles via context menu with OK
    Given a new Text Document is created
    And a 2D chart is inserted via main menu Insert Object Chart
    When the Chart Wall dialogue is triggered by double clicking the chart
    Then the Chart Wall dialogue should pop out
    When a style is selected from the styles drop down combo box
    Then the style should change according to the choice
    When a color is selected from the color drop down combo box
    Then the border color should change according to the choice
    When the width is increased or reduced using the up/down arrows
    Then the border width should increase or reduce accordingly
    When transparency values of 0%, 35%, 50%, 75%, and 100% are set
    Then the border should disappear at 100% and become increasingly vague as the value increases
    When the style, color, width, and transparency steps are repeated several times
    Then the selections should be preserved
    When the OK button is clicked
    Then all selected styles should apply to the chart successfully
    When undo and redo are triggered from the edit menu
    Then undo and redo should work correctly

  Scenario: Cancel border style changes via context menu
    Given a new Text Document is created
    And a 2D chart is inserted via main menu Insert Object Chart
    When the Chart Wall dialogue is triggered by double clicking the chart
    Then the Chart Wall dialogue should pop out
    When a style is selected from the styles drop down combo box
    Then the style should change according to the choice
    When a color is selected from the color drop down combo box
    Then the border color should change according to the choice
    When the width is increased or reduced using the up/down arrows
    Then the border width should increase or reduce accordingly
    When transparency values of 0%, 35%, 50%, 75%, and 100% are set
    Then the border should disappear at 100% and become increasingly vague as the value increases
    When the style, color, width, and transparency steps are repeated several times
    Then the selections should be preserved
    When the CANCEL button is clicked
    Then all selected styles should NOT apply to the chart
    When undo and redo are triggered from the edit menu
    Then undo and redo should work correctly
