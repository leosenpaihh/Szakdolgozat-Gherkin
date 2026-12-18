# Csoport: 51
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html

Feature: Chart Position and Size Dialog Undo Redo

Background:
Given a new text document is created
And a chart is created in the document

Scenario Outline: Verify Position and Size dialog operations for chart elements
Given the "<element>" inside the chart is selected
When I open the Position and Size dialog
And I change "Position X" to "4"
And I change "Position Y" to "2"
And I change "Width" to "<width_value>"
And I press the Reset push button
Then all changes return to initial values
When I change the Base Point to "middle-center"
And I change "Position X" to "4"
And I change "Position Y" to "2"
And I change "Width" to "<width_value>"
And I press the OK push button
Then the dialog closes
When I open the Position and Size dialog via Format menu
And I press the Cancel push button
Then the dialog closes
When I undo the last action
Then the modifications are undone
When I redo the last action
Then the modifications are redone

Examples:
| element | width_value |
| Legend  |             |
| Wall    | 4           |
