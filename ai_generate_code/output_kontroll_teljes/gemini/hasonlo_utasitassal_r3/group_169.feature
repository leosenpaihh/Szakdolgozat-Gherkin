# Csoport: 169
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-682_AutoFit_-_Column.html

Feature: Table AutoFit functionality

Background:
Given a new text document is created
And a table is created with data of varying lengths

Scenario: Optimal Row Height
When the user changes the row height
And selects menu Table -> AutoFit -> Optimal Row Height
Then the row height is adjusted to match the contents of the cell
And the undo and redo actions work successfully

Scenario: Distribute Rows Equally
When the user changes the height of multiple rows
And selects the rows
And selects menu Table -> AutoFit -> Distribute Rows Equally
Then the height of the selected rows is adjusted to match the tallest row in the selection

Scenario: Optimal Column Width
When the user changes the column width
And selects menu Table -> AutoFit -> Optimal Column Width
Then the column width is adjusted to match the contents of the cell
And the undo and redo actions work successfully

Scenario: Distribute Columns Evenly
When the user changes the width of multiple columns
And selects the columns
And selects menu Table -> AutoFit -> Distribute Columns Evenly
Then the width of the selected columns is adjusted to match the widest column in the selection
And the total width of the table does not exceed the width of the page
