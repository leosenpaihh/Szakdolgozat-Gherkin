# Csoport: 60
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Area Properties in Writer

Background:
Given I have a new Text Document
And I insert a 2D Chart object
And I double click the chart to open the Chart Wall dialogue

Scenario Outline: Manage Chart Wall Area properties
When I select <FillType> and <Selection>
And I click the <Button> button
Then the <ExpectedResult>
And I perform an Undo and Redo operation
And the Undo and Redo work correctly
And I reopen the Chart Wall dialogue
And I select <FillType> and <NewSelection>
Then the <VerificationAction> is successful

Examples:
| FillType | Selection | Button | ExpectedResult | NewSelection | VerificationAction |
| Color | Any color | OK | color is applied | Any color | color change is applied |
| Gradient | Gradient | OK | options listed and Automatic checked | Any gradient | gradient is refreshed |
| Hatching | Any hatching | OK | hatching is refreshed | Any hatching | background color change is refreshed |
| Bitmap | Any bitmap | OK | bitmap is refreshed | Bitmap properties | bitmap reset is successful |

Scenario Outline: Cancel Chart Wall Area properties
When I select <FillType> and <Selection>
And I click the Cancel button
Then the color should NOT apply to the background of the chart
And I perform an Undo and Redo operation
And the Undo and Redo work correctly
And I reopen the Chart Wall dialogue
And I select <FillType> and <NewSelection>
Then the <VerificationAction> is successful

Examples:
| FillType | Selection | NewSelection | VerificationAction |
| Color | Any color | Any color | color change is applied |
| Gradient | Gradient | Any gradient | gradient is refreshed |
| Hatching | Any hatching | Any hatching | background color change is refreshed |
| Bitmap | Any bitmap | Bitmap properties | bitmap reset is successful |
