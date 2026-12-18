# Cluster: 130
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 130
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-712_Extend_Cell_Delete_Cell_Boundary_Column.html
Feature: Extend Cell Delete Cell Boundary Column

  Scenario: Verify that specific cells can be deleted properly at the column boundary
    Given a new spreadsheet is created
    When I input data into a cell in the last column and select it
    And I trigger the create new cells action
    Then the Delete Cells dialog prompts
    When I select Shift cells left and click OK
    Then the selected cell is deleted
    And I input data into cells in the last column
    And I create cell comments for cells in the last column
    And I change text properties of cells in the last column
    Then the operations are performed properly
    When I select a range of cells that includes the last column
    And I repeat the delete cell process
    Then the selected cells are deleted
    When I repeat the process and select Entire column while deleting cells
    Then the specific cells are deleted

