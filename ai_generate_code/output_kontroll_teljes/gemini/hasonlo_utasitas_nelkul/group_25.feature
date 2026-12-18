# Csoport: 25
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: Chart Wall Transparency Configuration

Background:
Given a new Text Document is created
And a 2D chart is inserted into the document
When I double click on the chart to trigger the Chart Wall dialogue

Scenario Outline: Verify Chart Wall transparency settings with cancellation
Given I navigate to the Area tab and select a <FillType>
And I navigate to the Transparency tab
And I select the no transparency mode
Then no transparency should be applied
When I select the transparency radio box
And I change the value from 0% to 100%
Then the color should become increasingly transparent up to 100%
When I select the gradient radio button
And I change the style properties
Then the style should change accordingly
When I click the CANCEL button
Then no changes should be applied to the chart
And undo and redo functionality should work correctly

Examples:
| FillType |
| Color |
| Gradient |
| Hatching |
| Bitmap |

Scenario Outline: Verify Chart Wall transparency settings with confirmation
Given I navigate to the Area tab and select a <FillType>
And I navigate to the Transparency tab
And I select the no transparency mode
Then no transparency should be applied
When I select the transparency radio box
And I change the value from 0% to 100%
Then the color should become increasingly transparent up to 100%
When I select the gradient radio button
And I change the style properties
Then the style should change accordingly
When I click the OK button
Then all changes should be applied correctly
And undo and redo functionality should work correctly

Examples:
| FillType |
| Color |
| Gradient |
| Hatching |
| Bitmap |
