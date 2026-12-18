# Csoport: 88
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Borders Tab via Context Menu

  Background:
    Given a new Text Document is open
    And a 2D chart is inserted via Insert > Object > Chart

  Scenario Outline: Apply border styles via Chart Wall Borders tab and confirm with OK
    Given the Chart Wall dialog is opened by double-clicking the chart
    When the Borders tab is selected
    And a style is chosen from the style drop-down
    Then the style should change in the preview area
    When a color is chosen from the color drop-down
    Then the border color should change in the preview area
    When the border width is increased or reduced using the up/down arrows
    Then the border width should increase or reduce accordingly
    When the transparency value is set to "<transparency>"
    Then the border should become increasingly vague as transparency increases
    And the border should disappear at 100% transparency
    When steps 4 to 7 are repeated several times
    And the OK button is clicked
    Then all selected styles should be applied to the chart
    When undo and redo are triggered from the Edit menu
    Then undo and redo should work correctly

    Examples:
      | transparency |
      | 0%           |
      | 35%          |
      | 50%          |
      | 75%          |
      | 100%         |

  Scenario: Cancel border style changes via Chart Wall Borders tab
    Given the Chart Wall dialog is opened by double-clicking the chart
    When the Borders tab is selected
    And a style is chosen from the style drop-down
    Then the style should change in the preview area
    When a color is chosen from the color drop-down
    Then the border color should change in the preview area
    When the border width is increased or reduced using the up/down arrows
    Then the border width should increase or reduce accordingly
    When the transparency value is set to 0%, 35%, 50%, 75% and 100%
    Then the border should become increasingly vague as transparency increases
    And the border should disappear at 100% transparency
    When steps 4 to 7 are repeated several times
    And the CANCEL button is clicked
    Then all selected styles should NOT be applied to the chart
    When undo and redo are triggered from the Edit menu
    Then undo and redo should work correctly
