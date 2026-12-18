# Csoport: 60
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Area Tab via Context Menu

  Background:
    Given a new Text Document is created
    And a 2D chart is created via Insert > Object > Chart
    And the Chart Wall dialogue is opened by double-clicking on the chart

  Scenario Outline: Fill options with OK button
    When the user selects "<FillType>" from the Fill drop down combo box
    And selects any available option from the list
    And clicks the OK button
    Then the selected "<FillType>" is applied to the chart wall background
    And undo and redo from the edit menu works correctly
    And reopening the Chart Wall dialogue refreshes the selected "<FillType>" correctly

    Examples:
      | FillType |
      | Color    |
      | Gradient |
      | Hatching |
      | Bitmap   |

  Scenario: Gradient automatic checkbox is checked
    When the user selects Gradient from the Fill drop down combo box
    Then the available options are listed
    And the Automatic checkbox is checked

  Scenario: Hatching background color change
    Given Hatching is selected as the fill type
    When the user changes the hatching background color
    Then the changes are refreshed correctly

  Scenario: Bitmap properties reset
    Given Bitmap is selected as the fill type
    When the user changes the properties of the bitmap and clicks the reset button
    Then the bitmap is restored to its initial state

  Scenario: Fill options with Cancel button
    When the user selects Color from the Fill drop down combo box
    And selects any color from the color panel
    And clicks the Cancel button
    Then the selected color is NOT applied to the chart wall background
    And undo and redo from the edit menu works correctly
    And reopening the Chart Wall dialogue and selecting any color refreshes the color according to the selection

  Scenario: Gradient and Hatching with Cancel flow
    When the user selects Gradient from the Fill drop down combo box
    Then the available options are listed
    And the Automatic checkbox is checked
    And undo and redo from the edit menu works correctly
    When the user reopens the Chart Wall dialogue and selects any gradient
    Then the selected gradient is refreshed
    When the user selects Hatching from the Fill combo box and selects any item from the list
    Then the selected hatching is refreshed correctly
    And undo and redo from the edit menu works correctly
    When the user reopens the Chart Wall dialogue and changes the hatching background color
    Then the changes are refreshed correctly

  Scenario: Bitmap with Cancel flow
    When the user selects Bitmap from the Fill drop down combo box
    And selects any bitmap from the list
    Then the selected bitmap is refreshed
    And undo and redo from the edit menu works correctly
    When the user reopens the Chart Wall dialogue and changes the properties of the bitmap
    And clicks the reset button
    Then the bitmap is restored to its initial state
