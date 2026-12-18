# Cluster: 63
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Delete Contents functionality in spreadsheet

Background:
Given a new spreadsheet is created
And contents are input into cells
And cell comments are created for some cells
And cell properties are changed for some cells

Scenario: Delete specific cell contents
Given I insert objects into the sheet
And I select a range covering data and objects
When I choose to delete contents
And I select only the "Formula" option in the Delete Contents dialog
Then only formulas in the selected range are deleted
And other cell contents and objects are kept intact
And undo and redo operations perform properly

Scenario Outline: Delete normal cell contents
When I select the cells containing input data
And I delete the contents
Then the normal contents in selected cells are deleted
But cell comments and properties are kept
And undo and redo operations perform properly