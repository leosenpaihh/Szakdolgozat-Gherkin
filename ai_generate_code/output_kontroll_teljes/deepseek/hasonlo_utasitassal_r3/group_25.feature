# Csoport: 25
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: Writer 2D Chart Chart Wall Transparency Tab

  Background:
    Given a new Text Document is created
    And a 2D chart is inserted via main menu Insert - Object - Chart
    And the Chart Wall dialogue is opened by double clicking on the chart

  Scenario: Cancel Transparency Tab changes via context menu
    Given the Area tab is selected with a color chosen from the Fill drop down combo box
    And the Transparency tab is selected
    When no transparency mode is selected
    Then no transparency is applied for the selected color
    When the transparency radio box is selected and its value is changed from 0% to 100% using up/down arrow
    Then the color becomes increasingly transparent as the value increases
    And at 100% the area becomes blank
    When the gradient radio button is selected and type, CenterX, CenterY, Angle, Border, Start Value and End Value are changed
    Then the style changes accordingly
    When steps for Gradient are repeated for Hatching
    Then the style changes accordingly
    When steps for Gradient are repeated for Bitmap
    Then the style changes accordingly
    When the CANCEL button of the dialogue is clicked
    Then no changes are applied
    When undo/redo is clicked from the edit menu
    Then undo and redo works correctly

  Scenario: OK Transparency Tab changes via context menu
    Given the Area tab is selected with a color chosen from the Fill drop down combo box
    And the Transparency tab is selected
    When no transparency mode is selected
    Then no transparency is applied for the selected color
    When the transparency radio box is selected and its value is changed from 0% to 100% using up/down arrow
    Then the color becomes increasingly transparent as the value increases
    And at 100% the area becomes blank
    When the gradient radio button is selected and type, CenterX, CenterY, Angle, Border, Start Value and End Value are changed
    Then the style changes accordingly
    When steps for Gradient are repeated for Hatching
    Then the style changes accordingly
    When steps for Gradient are repeated for Bitmap
    Then the style changes accordingly
    When the OK button of the dialogue is clicked
    Then all changes are applied correctly
    When undo/redo is clicked from the edit menu
    Then undo and redo works correctly
