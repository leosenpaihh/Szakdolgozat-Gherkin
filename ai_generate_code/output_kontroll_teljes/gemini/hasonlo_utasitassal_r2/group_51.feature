# Csoport: 51
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html

Feature: Chart Element Position and Size Undo and Redo

Background:
Given a new Text Document
And a chart is created

Scenario Outline: Verify Position and Size dialog operations for chart elements
Given the <element> inside the chart is selected
When I right click on the <element> and choose 'Position and Size...'
Then the 'Position and Size' dialog is displayed
When I change 'Position X' to '4'
And I change 'Position Y' to '2'
And I modify additional properties: <properties>
And I press 'Reset'
Then the values should return to initial state
When I change 'Base Point' to 'middle-center'
And I change 'Position X' to '4'
And I change 'Position Y' to '2'
And I modify additional properties: <properties>
And I press 'OK'
Then the dialog closes
When I open 'Position and Size' via the 'Format' menu
And I press 'Cancel'
Then the dialog closes
When I press 'CTRL'+'Z'
Then the modifications should be undone
When I choose 'Edit' -> 'Redo'
Then the modifications should be redone

Examples:
| element | properties |
| Legend | |
| Wall | Width to 4 |
