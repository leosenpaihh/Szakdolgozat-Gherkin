# Csoport: 25
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: Writer 2D Chart Chart Wall Transparency Tab via Context Menu

  Background:
    Given a new Text Document is created
    And a 2D chart is inserted via main menu Insert - Object - Chart
    And the Chart Wall dialogue is triggered by double-clicking on the chart

  Scenario Outline: Verify transparency settings in Chart Wall dialogue with <action> button
    Given the Area tab is selected and a color is chosen from the Fill drop down combo box
    And the Transparency tab is selected
    When no transparency mode is selected
    Then no transparency is applied for the selected color
    When the transparency radio box is selected and its value is changed from 0% to 100% using up/down arrows
    Then the color becomes increasingly transparent as the value increases
    And at 100% the area becomes blank
    When the gradient radio button is selected and type, CenterX, CenterY, Angle, Border, Start Value and End Value are changed
    Then the style changes accordingly
    When the same transparency settings are applied for Gradient
    Then the same behavior is verified
    When the same transparency settings are applied for Hatching
    Then the same behavior is verified
    When the same transparency settings are applied for Bitmap
    Then the same behavior is verified
    When the <action> button of the dialogue is clicked
    Then <result>
    When undo/redo is triggered from the edit menu
    Then undo and redo work correctly

    Examples:
      | action | result                          |
      | CANCEL | no changes are applied          |
      | OK     | all changes are applied correctly |
