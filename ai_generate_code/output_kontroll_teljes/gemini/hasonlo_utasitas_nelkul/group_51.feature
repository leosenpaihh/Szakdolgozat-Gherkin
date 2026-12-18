# Csoport: 51
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html

Feature: Chart Element Position and Size Undo and Redo

Background:
Given a new Text Document is created
And a chart is created in the document

Scenario: Verify Legend Position and Size Undo and Redo
Given the legend is selected
When I right click on the legend
And I choose Position and Size
And I set Position X to 4
And I set Position Y to 2
And I press Reset
Then the values return to initial
When I change Base Point to middle-center
And I set Position X to 4
And I set Position Y to 2
And I press OK
Then the dialog closes
When I choose Format then Position and Size
And I press Cancel
Then the dialog closes
When I press CTRL+Z
Then the modifications are undone
When I choose Edit then Redo
Then the modifications are redone

Scenario: Verify Wall Position and Size Undo and Redo
Given the Wall is selected
When I right click on the Wall
And I choose Position and Size
And I set Position X to 4
And I set Position Y to 2
And I set Width to 4
Then the Height should be 2.28
When I press Reset
Then the values return to initial
When I change Base Point to middle-center
And I set Position X to 4
And I set Position Y to 2
And I set Width to 4
And I press OK
Then the dialog closes
When I choose Format then Position and Size
And I press Cancel
Then the dialog closes
When I press CTRL+Z
Then the modifications are undone
When I choose Edit then Redo
Then the modifications are redone
