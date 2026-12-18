# Cluster: 130
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 130
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-712_Extend_Cell_Delete_Cell_Boundary_Column.html
Feature: Verify deletion of specific cells in a spreadsheet at column boundaries

Background:
  Given a new spreadsheet is created
  
Scenario: Deleting cells correctly at column boundaries
  When I input data into a cell (AMJ2) in the last column (AMJ)
  And I select that cell
  Then data is input and cell is selected
  When I create new cells
  Then the Delete Cells dialog prompts
  When I select 'Shift cells left' and click the OK button
  Then the selected cell is deleted
  When I input data into some cells in the last column
  And I create cell comments for some cells in the last column
  And I change text and cell properties of some cells in the last column
  Then operations should be properly done
  When I select a range near the last column
  Then cells should be selected
  When I repeat the steps to delete cells
  Then the selected cells should be deleted
  When I repeat the previous steps and select 'Entire column' while deleting new cells
  Then specific cells should be deleted

