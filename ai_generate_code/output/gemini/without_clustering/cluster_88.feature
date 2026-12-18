# Cluster: 88
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
Feature: Chart Wall Borders Configuration

Scenario: Verify Chart Wall borders settings via context menu
Given I have a new text document
When I insert a 2D chart object
And I double click on the chart to open the Chart Wall dialogue
And I navigate to the borders tab
And I select a style from the styles drop down
Then the border style should change accordingly
When I select a color from the color drop down
Then the border color should change accordingly
When I adjust the width using the up/down arrows
Then the border width should update accordingly
When I set the transparency to 0%, 35%, 50%, 75%, and 100%
Then the border should become increasingly vague as the value increases
And the border should disappear at 100% transparency
When I click the OK button
Then all selected styles should be applied to the chart
When I perform undo and redo operations from the edit menu
Then undo and redo should work correctly

# Source: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html
Feature: Chart Wall Border Customization Cancellation

Background:
Given a new text document is created
And a 2D chart is inserted into the document

Scenario Outline: Verify canceling Chart Wall border changes
Given the Chart Wall dialogue is triggered by double clicking the chart
When the user selects style "<style>" from the styles combo box
And the user selects color "<color>" from the color combo box
And the user sets the border width to "<width>"
And the user sets the transparency to "<transparency>"
And the user clicks the CANCEL button
Then the changes to style, color, width, and transparency should not be applied to the chart

Examples:
| style   | color | width | transparency |
| Solid   | Red   | 1.00pt | 0%           |
| Dashed  | Blue  | 2.00pt | 35%          |
| Dotted  | Green | 0.50pt | 50%          |
| Solid   | Black | 3.00pt | 75%          |
| Solid   | Yellow| 1.50pt | 100%         |

Scenario: Verify undo and redo functionality after cancellation
Given the user has performed Chart Wall modifications and canceled
When the user clicks undo from the edit menu
Then the previous state of the document should be restored
When the user clicks redo from the edit menu
Then the action should be reapplied correctly

