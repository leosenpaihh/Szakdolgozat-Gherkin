# Cluster: 185
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 185
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-711_Extend_Cell_Create_Cell_Basic_Entire_row.html
Feature: Extend Cell - Create Cell Basic Entire row

Scenario: Verify that new cells can be created properly - entire row
Given a new spreadsheet
And I input data into a range
When I focus on one cell in the range
And I trigger the create cells dialog
And I select 'Entire row'
And I click the OK button
Then an empty row is inserted
When I input data into a range
And I select a m-row by n-column range
And I trigger the create cells dialog
And I select 'Entire row'
And I click the OK button
Then M empty rows are inserted
When I undo several times
And I redo several times
Then undo and redo perform properly

