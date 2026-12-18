# Csoport: 60
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Area Tab Functionality

Background:
Given a new text document is created
And a 2D chart is inserted into the document

Scenario: Verify Chart Wall Area Tab changes with OK button
When I double click on the chart to trigger the Chart Wall dialogue
And I select color from the Fill drop down and choose a color
And I click on the OK button
Then the selected color should be applied to the chart background
When I perform undo/redo from the edit menu
Then undo and redo should work correctly
When I reopen the chart wall dialogue and select a new color
Then the color should change according to the selection
When I select Gradient from the Fill drop down
Then available options should be listed and the Automatic checkbox should be checked
When I perform undo/redo from the edit menu
Then undo and redo should work correctly
When I reopen the chart wall dialogue and select a gradient
Then the selected gradient should be refreshed
When I select Hatching from the Fill combo box and select an item
Then the selected hatching should be refreshed correctly
When I perform undo/redo from the edit menu
Then undo and redo should work correctly
When I reopen the chart wall dialogue and change the hatching background color
Then changes should be refreshed correctly
When I select Bitmap from the Fill drop down and select a bitmap
Then the selected bitmap should be refreshed
When I perform undo/redo from the edit menu
Then undo and redo should work correctly
When I reopen the chart wall dialogue and change bitmap properties and hit reset
Then the bitmap should revert to the initial one

Scenario: Verify Chart Wall Area Tab changes with Cancel button
When I double click on the chart to trigger the Chart Wall dialogue
And I select color from the Fill drop down and choose a color
And I click on the Cancel button
Then the selected color should NOT be applied to the chart background
When I perform undo/redo from the edit menu
Then undo and redo should work correctly
When I reopen the chart wall dialogue and select a new color
Then the color should change according to the selection
When I select Gradient from the Fill drop down
Then available options should be listed and the Automatic checkbox should be checked
When I perform undo/redo from the edit menu
Then undo and redo should work correctly
When I reopen the chart wall dialogue and select a gradient
Then the selected gradient should be refreshed
When I select Hatching from the Fill combo box and select an item
Then the selected hatching should be refreshed correctly
When I perform undo/redo from the edit menu
Then undo and redo should work correctly
When I reopen the chart wall dialogue and change the hatching background color
Then changes should be refreshed correctly
When I select Bitmap from the Fill drop down and select a bitmap
Then the selected bitmap should be refreshed
When I perform undo/redo from the edit menu
Then undo and redo should work correctly
When I reopen the chart wall dialogue and change bitmap properties and hit reset
Then the bitmap should revert to the initial one
