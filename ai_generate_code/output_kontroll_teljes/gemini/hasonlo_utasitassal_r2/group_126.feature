# Csoport: 126
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html

Feature: Chart Element Position and Size Adjustment

Background:
Given a new Text Document
And a chart is created in the document

Scenario Outline: Verify Legend Position and Size auto-fit behavior
Given the "<element>" is selected
When I right click on the "<element>"
And I choose "Position and Size..." from the context menu
And I set the Base Point to "<base_point>"
And I set "Position Y" to "<pos_y_input>"
And I set "Position X" to "<pos_x_input>"
Then the "Position Y" value should be "<pos_y_expected>"
And the "Position X" value should be "<pos_x_expected>"
And I press "Cancel"
And the dialog closes

Examples:
| element | base_point      | pos_y_input | pos_x_input | pos_y_expected | pos_x_expected |
| Legend  | bottom-left     | 0           | 0           | 0.62           | 0.81           |
| Legend  | middle-center   | 100         | 100         | 3.23           | 5.90           |

Scenario: Verify Wall Position and Size auto-fit behavior
Given the "Wall" is selected
When I right click on the "Wall"
And I choose "Position and Size..." from the context menu
And I set the Base Point in group "Position" to "bottom-left"
And I set "Position Y" to "0"
And I set "Position X" to "0"
Then the "Position Y" value should be "0.62"
And the "Position X" value should be "0.81"
When I set the Base Point in group "Position" to "middle-center"
And I set "Position Y" to "100"
And I set "Position X" to "100"
Then the "Position Y" value should be "3.23"
And the "Position X" value should be "5.90"
And I set the Base Point in group "Size" to "bottom-left"
And I set "Width" to "0"
And I set "Height" to "0"
Then the "Width" value should be "0.01"
And the "Height" value should be "0.02"
When I uncheck "Keep ratio"
And I set "Width" to "100"
And I set "Height" to "100"
Then the "Width" value should be "5.71"
And the "Height" value should be "5.19"
And I press "Cancel"
And the dialog closes
