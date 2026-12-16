# Cluster: 17
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
Feature: Cell Editability after Switching Cells

  Background:
    Given Open the sample file

  Scenario: Cell is not locked after switching from validity cell to source cells
    When On sheet1, select a value for Cell F19
    And Select F14 (Any cell from Cell F14 to F17)
    And Try to enter the edit mode
    Then Verify cells in sheet1 are editable
    And Repeat several times

# Source: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
Feature: Cell Locking Behavior

  Background: 
    Given the sample file is open

  Scenario: Cell will not be locked after switching from validity cell to source cells
    Given on sheet1, a value is selected for Cell F19
    And Cell F14 is selected
    When entering edit mode
    Then cells in sheet1 should be editable
    And this should be repeatable multiple times

