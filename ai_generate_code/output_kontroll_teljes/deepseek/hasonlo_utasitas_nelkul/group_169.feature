# Csoport: 169
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-682_AutoFit_-_Column.html

Feature: AutoFit Row and Column

Scenario: Optimal Row Height and Distribute Rows Equally
Given a new Text Document is created
And a table is created with data in cells where the string length is different
When the row height is changed
And the menu Table->AutoFit->Optimal Row Height is selected
Then the row height is adjusted to match the contents of the cell
When Undo/Redo is performed
Then it succeeds
When some rows height are changed and then selected
And the menu Table->AutoFit->Distribute Rows Equally is selected
Then the height of the selected rows is adjusted to match the height of the tallest row in the selection
And the test is marked as Manual with Importance

Scenario: Optimal Column Width and Distribute Columns Evenly
Given a new Text Document is created
And a table is created with data in cells where the string length is different
When the column width is changed
And the menu Table->AutoFit->Optimal Column Width is selected
Then the column width is adjusted to match the contents of the cell
When Undo/Redo is performed
Then it succeeds
When some column width is changed and then selected
And the menu Table->AutoFit->Distribute Columns Evenly is selected
Then the width of the selected columns is adjusted to match the width of the widest column in the selection
And the total width of the table does not exceed the width of the page
And the test is marked as Manual with Importance
