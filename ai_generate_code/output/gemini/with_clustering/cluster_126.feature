# Cluster: 126
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Chart Position and Size AutoFit

Background:
Given I have a new text document
And I create a chart in the document

Scenario Outline: Verify Chart Element Position and Size AutoFit behavior
Given I select the "<element>" in the chart
When I right click on the "<element>"
And I choose "Position and Size..." from the context menu
Then the "Position and Size" dialog is displayed
And I set the "Base Point" to "<base_point>"
When I set "Position Y" to "<pos_y_input>"
Then "Position Y" should be "<pos_y_expected>"
When I set "Position X" to "<pos_x_input>"
Then "Position X" should be "<pos_x_expected>"
And I press the "Cancel" button
Then the dialog is closed

Examples:
| element | base_point      | pos_y_input | pos_y_expected | pos_x_input | pos_x_expected |
| Legend  | bottom-left     | 0           | 0.62           | 0           | 0.81           |
| Legend  | middle-center   | 100         | 3.23           | 100         | 5.90           |
| Wall    | bottom-left     | 0           | 0.62           | 0           | 0.81           |
| Wall    | middle-center   | 100         | 3.23           | 100         | 5.90           |

Scenario: Verify Chart Wall Size AutoFit
Given I select the "Wall" in the chart
And I choose "Position and Size..." from the context menu
And I set the "Base Point" in group "Size" to "bottom-left"
When I set "Width" to "0"
Then "Width" should be "0.01"
When I set "Height" to "0"
Then "Width" should be "0.02"
And I un-check "Keep ratio"
When I set "Width" to "100"
Then "Width" should be "5.71"
When I set "Height" to "100"
Then "Height" should be "5.19"
And I press the "Cancel" button
Then the dialog is closed