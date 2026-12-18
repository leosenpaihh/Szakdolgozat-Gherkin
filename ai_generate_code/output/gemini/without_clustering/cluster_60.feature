# Cluster: 60
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
Feature: Chart Wall Area Tab Functionality

Background:
Given I have a new text document
And I insert a 2D chart object

Scenario: Verify Chart Wall Area Tab functionality and Undo/Redo operations
When I double click on the chart to trigger the Chart Wall dialogue
Then the Chart Wall dialogue should pop out
When I select a color from the Fill drop down combo box and click OK
Then the selected color is applied to the background of the chart
When I click undo from the edit menu
Then the undo operation works correctly
When I click redo from the edit menu
Then the redo operation works correctly
When I open the chart wall dialogue and select a new color
Then the color changes according to the selection
When I select Gradient from the Fill drop down combo box
Then the gradient options are listed and the Automatic checkbox is checked
When I click undo from the edit menu
Then the undo operation works correctly
When I click redo from the edit menu
Then the redo operation works correctly
When I open the chart wall dialogue and select a new gradient
Then the selected gradient is refreshed
When I select Hatching from the Fill combo box and select an item
Then the selected hatching is refreshed
When I click undo from the edit menu
Then the undo operation works correctly
When I click redo from the edit menu
Then the redo operation works correctly
When I open the chart wall dialogue and select hatching and change its background color
Then the changes are refreshed correctly
When I select Bitmap from the Fill drop down combo box and select a bitmap
Then the selected bitmap is refreshed
When I click undo from the edit menu
Then the undo operation works correctly
When I click redo from the edit menu
Then the redo operation works correctly
When I reopen the chart wall dialogue and change the properties of the bitmap
And I hit the reset button
Then the bitmap is restored to the initial one

# Source: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html
Feature: Chart Wall Area Tab functionality and Undo/Redo operations

Background:
Given a new text document is created
And a 2D chart is inserted into the document

Scenario: Verify Chart Wall Area Tab Cancel and Undo/Redo operations
When I double click on the chart to trigger the Chart Wall dialogue
And I select a color from the Fill combo box
And I click on the Cancel button
Then the selected color is not applied to the background of the chart
When I click undo from the edit menu
Then the undo works correctly
When I click redo from the edit menu
Then the redo works correctly
When I open the chart wall dialogue again
And I select a color
Then the color changes according to the selection
When I select Gradient from the Fill combo box
Then the available options are listed
And the checkbox for Automatic is checked
When I click undo from the edit menu
Then the undo works correctly
When I click redo from the edit menu
Then the redo works correctly
When I open the chart wall dialogue again
And I select a gradient
Then the selected gradient is refreshed
When I select Hatching from the Fill combo box
And I select an item from the list
Then the selected hatching is refreshed correctly
When I click undo from the edit menu
Then the undo works correctly
When I click redo from the edit menu
Then the redo works correctly
When I open the chart wall dialogue again
And I select a hatching
And I change its background color
Then the changes are refreshed correctly
When I select Bitmap from the Fill combo box
And I select a bitmap from the list
Then the selected bitmap is refreshed
When I click undo from the edit menu
Then the undo works correctly
When I click redo from the edit menu
Then the redo works correctly
When I reopen the chart wall dialogue
And I change the properties of the bitmap
And I click the reset button
Then the bitmap is reverted to the initial one

