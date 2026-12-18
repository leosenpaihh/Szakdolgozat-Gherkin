# Cluster: 51
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Position and Size dialog functionality for chart elements

Background:
Given a new text document
And a chart is created in the document

Scenario Outline: Verify Position and Size dialog operations with Undo/Redo for chart elements
Given the "<element>" inside the chart is selected
When the user opens the "Position and Size" dialog via context menu
And the user sets "Position X" to "4"
And the user sets "Position Y" to "2"
And the user performs the specific element operation "<operation>"
And the user presses the "Reset" button
Then the dialog values return to initial states
When the user changes "Base Point" to "middle-center"
And the user sets "Position X" to "4"
And the user sets "Position Y" to "2"
And the user performs the specific element operation "<operation>"
And the user presses the "OK" button
Then the dialog closes correctly
When the user opens the "Position and Size" dialog via "Format" menu
And the user presses the "Cancel" button
Then the dialog closes correctly
When the user presses "CTRL+Z"
Then the modifications are undone
When the user chooses "Edit" then "Redo"
Then the modifications are redone

Examples:
| element | operation |
| Legend | |
| Wall | sets Width to 4 |