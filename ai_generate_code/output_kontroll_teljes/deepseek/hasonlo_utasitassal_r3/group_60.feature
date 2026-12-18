# Csoport: 60
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html

Feature: Writer 2D Chart Chart Wall Area Tab via Context Menu

  Background:
    Given a new Text Document
    And a 2D chart created via main menu Insert -) Object -) Chart
    And the Chart Wall dialogue is triggered by double clicking on the chart

  Scenario: AOOTest-637 Apply fill settings with OK
    When I select color from the Fill combo box and choose a color from the color panel and click OK
    Then the selected color is applied to the background of the chart
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again and select any color
    Then the color changes according to the selection
    When I select Gradient from the drop down combo box
    Then the available options are listed and the Automatic checkbox is checked
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again and select any gradient
    Then the selected gradient is refreshed
    When I select Hatching from the Fill combo box and select any item from the list
    Then the selected hatching is refreshed in the bottom in the right way
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again and select any hatching and change its background color
    Then the changes are refreshed correctly
    When I select Bitmap from the Fill drop down combo box and select any bitmap from the list
    Then the selected bitmap is refreshed
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I reopen the chart wall dialogue and change the properties of the bitmap and hit reset
    Then the bitmap is stored to the initial one

  Scenario: AOOTest-636 Apply fill settings with Cancel
    When I select color from the Fill combo box and choose a color from the color panel and click Cancel
    Then the selected color is NOT applied to the background of the chart
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again and select any color
    Then the color changes according to the selection
    When I select Gradient from the drop down combo box
    Then the available options are listed and the Automatic checkbox is checked
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again and select any gradient
    Then the selected gradient is refreshed
    When I select Hatching from the Fill combo box and select any item from the list
    Then the selected hatching is refreshed in the bottom in the right way
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again and select any hatching and change its background color
    Then the changes are refreshed correctly
    When I select Bitmap from the Fill drop down combo box and select any bitmap from the list
    Then the selected bitmap is refreshed
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I reopen the chart wall dialogue and change the properties of the bitmap and hit reset
    Then the bitmap is stored to the initial one
