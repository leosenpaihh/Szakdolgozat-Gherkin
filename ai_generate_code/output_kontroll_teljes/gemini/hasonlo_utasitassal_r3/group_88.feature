# Csoport: 88
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Borders Tab Configuration

Background:
Given a new text document
And a 2D chart is created via Insert menu Object Chart
And the Chart Wall dialogue is triggered by double clicking the chart

Scenario Outline: Modify chart wall border properties
When I set the border style to "<style>"
And I set the border color to "<color>"
And I set the border width to "<width>"
And I set the transparency to "<transparency>"
Then the border style should update to "<style>"
And the border color should update to "<color>"
And the border width should update to "<width>"
And the border transparency effect should match "<transparency>"

Examples:
| style  | color | width | transparency |
| Dash   | Blue  | 1.0pt | 0%           |
| Solid  | Red   | 2.5pt | 35%          |
| Dotted | Green | 0.5pt | 50%          |
| Dash   | Black | 3.0pt | 75%          |
| Solid  | Yellow| 1.5pt | 100%         |

Scenario: Apply chart wall border changes
When I apply the border settings
And I click the OK button
Then all selected styles should be applied to the chart successfully
And undo and redo operations should work correctly

Scenario: Cancel chart wall border changes
When I apply the border settings
And I click the CANCEL button
Then the selected styles should not be applied to the chart
And undo and redo operations should work correctly
