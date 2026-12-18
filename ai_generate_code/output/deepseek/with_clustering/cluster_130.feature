# Cluster: 130
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 130
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-712_Extend_Cell_Delete_Cell_Boundary_Column.html
Feature: Delete Cells at Column Boundary

  Scenario: Verify specific cells can be deleted properly at column boundary
    Given a new spreadsheet is created
    When the user inputs data into a cell in the last column and selects it
    And the user creates new cells
    Then the Delete Cells dialog is prompted
    When the user selects 'Shift cells left' and clicks OK
    Then the selected cell is deleted
    When the user inputs data into some cells in the last column, creates cell comments for some cells in the last column, and changes text and cell properties of some cells in the last column
    Then the operations are properly done
    When the user selects a range near the last column covering the last column
    Then the cells are selected
    When the user repeats the delete cells steps
    Then the selected cells are deleted
    When the user repeats the previous steps and selects 'Entire column' while deleting new cells
    Then the specific cells are deleted

