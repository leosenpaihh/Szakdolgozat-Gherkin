# Csoport: 60
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Configuration in 2D Chart

  Background:
    Given a New a Text Document

  Scenario: Configure Chart Wall with Color and apply changes
    When I go to main menu, select Insert-)Object-)Chart and create 2D chart
    And I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I select a color item from the drop down combo box for Fill, then select any color from the color panel and Click on the OK button
    Then the selected color will apply to the fill the background of the chart
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again, and select any color
    Then the color will change according to the selection
    When I select Gradient from the drop down combo box
    Then the available options will be listed and checkbox for Automatic is checked
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again, and select any gradient
    Then the selected gradient will be refreshed
    When I select Hatching from the Fill Combo box and from the listed item, select anyone from the list
    Then the selected hatching will refresh in the bottom in the right way
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again, and select any hatching and change its background color
    Then changes will be refreshed correctly
    When I select Bitmap from the Fill drop down combo box and select any bitmap from the list
    Then the selected bitmap will be refreshed
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I reopen the chart wall dialogue and change the properties of the bitmap and hit reset button
    Then the bitmap will be stored to the initial one

  Scenario: Configure Chart Wall with Color and Cancel changes
    When I go to main menu, select Insert-)Object-)Chart and create 2D chart
    And I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I select a color item from the drop down combo box for Fill, then select any color from the color panel and Click on the Cancel button
    Then the selected color will NOT apply to the background of the chart
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again, and select any color
    Then the color will change according to the selection
    When I select Gradient from the drop down combo box
    Then the available options will be listed and Checkbox for Automatic is checked
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again, and select any gradient
    Then the selected gradient will be refreshed
    When I select Hatching from the Fill Combo box and from the listed item, select anyone from the list
    Then the selected hatching will refresh in the bottom in the right way
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I open the chart wall dialogue again, and select any hatching and change its background color
    Then changes will be refreshed correctly
    When I select Bitmap from the Fill drop down combo box and select any bitmap from the list
    Then the selected bitmap will be refreshed
    When I click undo/redo from the edit menu
    Then the undo and redo works correctly
    When I reopen the chart wall dialogue and change the properties of the bitmap and hit reset button
    Then the bitmap will be stored to the initial one
