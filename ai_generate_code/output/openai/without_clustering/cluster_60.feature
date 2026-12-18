# Cluster: 60
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
Feature: Chart Wall Customization

  Background:
    Given the user has a 2D chart open

  Scenario: Change Background Fill Color
    When the user selects "Insert" -> "Object" -> "Chart" to create a 2D chart
    And the user double clicks on the chart to open the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When the user selects a color from the Fill drop down combo box and clicks the OK button
    Then the selected color will apply to the background of the chart
    When the user clicks undo from the edit menu
    Then the undo works correctly
    When the user clicks redo from the edit menu
    Then the redo works correctly

  Scenario: Change Background Gradient
    When the user opens the Chart Wall dialogue again and selects a color
    Then the color will change according to the selection
    When the user selects "Gradient" from the Fill combo box
    Then the available options will be listed and the checkbox for Automatic is checked
    When the user clicks undo from the edit menu
    Then the undo works correctly
    When the user clicks redo from the edit menu
    Then the redo works correctly
    When the user opens the Chart Wall dialogue again and selects a gradient
    Then the selected gradient will be refreshed

  Scenario: Change Background Hatching
    When the user selects "Hatching" from the Fill Combo box and selects an item from the list
    Then the selected hatching will refresh correctly
    When the user clicks undo from the edit menu
    Then the undo works correctly
    When the user clicks redo from the edit menu
    Then the redo works correctly
    When the user opens the Chart Wall dialogue again, selects a hatching, and changes its background color
    Then the changes will be refreshed correctly

  Scenario: Change Background Bitmap
    When the user selects "Bitmap" from the Fill drop down combo box and selects a bitmap from the list
    Then the selected bitmap will be refreshed
    When the user clicks undo from the edit menu
    Then the undo works correctly
    When the user clicks redo from the edit menu
    Then the redo works correctly
    When the user reopens the Chart Wall dialogue and changes the properties of the bitmap and hits the reset button
    Then the bitmap will be stored to the initial one

# Source: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html
Feature: Chart Wall Area Tab Functionality

  Background:
    Given I have created a 2D chart

  Scenario: Canceling color selection in Chart Wall dialogue
    When I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I select a color from the Fill combo box and click on the Cancel button
    Then the selected color will NOT apply to the background of the chart

  Scenario: Undo and Redo functionality
    When I click undo from the edit menu
    Then the undo works correctly
    When I click redo from the edit menu
    Then the redo works correctly

  Scenario: Changing color in Chart Wall dialogue
    When I open the chart wall dialogue again and select any color
    Then the color will change according to the selection

  Scenario: Gradient option in Chart Wall dialogue
    When I select Gradient from the Fill combo box
    Then the available options will be listed
    And the Checkbox for Automatic is checked

  Scenario: Changing gradient in Chart Wall dialogue
    When I open the chart wall dialogue again and select any gradient
    Then the selected gradient will be refreshed

  Scenario: Hatching option in Chart Wall dialogue
    When I select Hatching from the Fill combo box and select an item from the list
    Then the selected hatching will refresh in the bottom in the right way

  Scenario: Changing background color with hatching
    When I open the chart wall dialogue again and select any hatching and change its background color
    Then the changes will be refreshed correctly

  Scenario: Bitmap option in Chart Wall dialogue
    When I select Bitmap from the Fill combo box and select any bitmap from the list
    Then the selected bitmap will be refreshed

  Scenario: Resetting bitmap properties
    When I reopen the chart wall dialogue and change the properties of the bitmap and hit the reset button
    Then the bitmap will be stored to the initial one

