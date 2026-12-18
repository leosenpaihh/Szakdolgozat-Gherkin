# Csoport: 25
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: Chart Wall Transparency Configuration

Background:
Given a new Text Document
And a 2D chart is created via Insert Object Chart
And the Chart Wall dialogue is opened by double clicking the chart

Scenario Outline: Configure Chart Wall Transparency and confirm changes
Given the Area fill is set to "<FillType>"
And the Transparency tab is selected
And the transparency mode is set to "No Transparency"
Then no transparency is applied
When the transparency value is set to "<Value>%"
Then the color transparency increases accordingly to "<Value>%"
When the fill style is changed to "<FillType>" with properties "<Properties>"
Then the style changes accordingly
When the "<Button>" button is clicked
Then the changes are applied as "<ExpectedResult>"
And undo and redo functionality works correctly

Examples:
| FillType | Value | Properties | Button | ExpectedResult |
| Color | 100 | CenterX, CenterY, Angle, Border | OK | Applied |
| Gradient | 50 | CenterX, CenterY, Angle, Border | OK | Applied |
| Hatching | 25 | CenterX, CenterY, Angle, Border | OK | Applied |
| Bitmap | 75 | CenterX, CenterY, Angle, Border | OK | Applied |
| Color | 100 | CenterX, CenterY, Angle, Border | CANCEL | No changes applied |
| Gradient | 50 | CenterX, CenterY, Angle, Border | CANCEL | No changes applied |
| Hatching | 25 | CenterX, CenterY, Angle, Border | CANCEL | No changes applied |
| Bitmap | 75 | CenterX, CenterY, Angle, Border | CANCEL | No changes applied |
