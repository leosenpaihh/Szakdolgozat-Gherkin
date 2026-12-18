# Cluster: 122
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 122
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-688_Cell_Alignment.html
Feature: Cell Alignment

  Scenario: Verify cell alignment functionality in a table
    Given I create a new spreadsheet
    And I create a table
    And I input data of varying string lengths into the cells
    When I select one cell
    And I select "Table" then "Cell Alignment" then "Top"
    Then the content's alignment should be changed to Top successfully
    When I select two cells
    And I select "Table" then "Cell Alignment" then "Center"
    Then the content's alignment should be changed to Center successfully
    When I select two cells
    And I select "Table" then "Merge Cells"
    Then the two cells should be merged into one cell successfully
    When I select the merged cell
    And I select "Table" then "Cell Alignment" then "Bottom"
    Then the content's alignment should be changed to Bottom successfully
    When I select some cells that include the merged cell
    And I select "Table" then "Cell Alignment" then "Bottom"
    Then all cells' content alignment should be changed to Bottom successfully
    When I perform undo and redo actions
    Then the undo and redo actions should be performed successfully

