# Csoport: 88
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html

Feature: Writer 2D Chart Wall Border Customization

Background:
Given a new Text Document
And a 2D chart is created via Insert Object Chart
And the Chart Wall dialogue is opened

Scenario Outline: Modify chart wall border properties
When the user sets the border style to "<style>"
And the user sets the border color to "<color>"
And the user sets the border width to "<width>"
And the user sets the transparency to "<transparency>"
Then the border preview should reflect the changes
And the border should become increasingly vague as transparency increases to 100%

Examples:
| style  | color | width | transparency |
| Solid  | Blue  | 1.00pt | 0%           |
| Dashed | Red   | 2.50pt | 35%          |
| Dotted | Green | 0.50pt | 50%          |
| Solid  | Black | 5.00pt | 75%          |
| Solid  | Gray  | 0.05pt | 100%         |

Scenario: Apply border changes to the chart
When the user modifies the border properties
And clicks on the OK button
Then all selected styles should apply to the chart successfully
And undo and redo functionality should work correctly

Scenario: Cancel border changes to the chart
When the user modifies the border properties
And clicks on the CANCEL button
Then the changes should NOT be applied to the chart
And undo and redo functionality should work correctly
