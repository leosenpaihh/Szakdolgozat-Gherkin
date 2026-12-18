# Cluster: 122
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 122
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-688_Cell_Alignment.html
Feature: Cell Alignment in Table

  Background:
    Given a new software environment
    And a table is created
    And data is input in the cells

  Scenario: Change cell alignment to Top
    When I select one cell and then select 'Table-)Cell Alignment-)Top'
    Then the content's alignment should be changed to Top successfully

  Scenario: Change cell alignment to Center
    When I select two cells and then select 'Table-)Cell Alignment-)Center'
    Then the content's alignment should be changed to Center successfully

  Scenario: Merge two cells
    When I select two cells and then select 'Table-)Merge Cells'
    Then the two cells merge to one cell successfully

  Scenario: Change merged cell alignment to Bottom
    When I select the merged cell and then select 'Table-)Cell Alignment-)Bottom'
    Then the content's alignment should be changed to Bottom successfully

  Scenario: Change all cells including merged cell alignment to Bottom
    When I select some cells that include the merged cell and then select 'Table-)Cell Alignment-)Bottom'
    Then all cell's content alignment should be changed to Bottom successfully

  Scenario: Undo and redo actions
    When I perform Undo/Redo some times
    Then Undo/Redo should be successful

  Scenario: Importance of manual actions
    Then the importance of manual actions should be noted

