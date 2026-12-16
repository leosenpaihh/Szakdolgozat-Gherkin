# Cluster: 17
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
Feature: Cell locking state after switching from validity cell to source cells

Scenario: Verify cells are editable after switching from validity cell to source cell
Given the sample file is open
And the user is on sheet1
When the user selects a value for cell F19
And the user selects cell F14
And the user tries to enter the edit mode
Then the cells in sheet1 should be editable
And the user repeats the action several times
And the cells in sheet1 should remain editable

# Source: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
Feature: Cell locking behavior when switching between validity and source cells

  Scenario: Verify cells remain editable after switching focus
    Given the user opens the sample file
    When the user selects a value for Cell F19 on sheet1
    And the user selects a cell from the range F14 to F17
    Then the user should be able to enter edit mode for the selected cell
    And the cells in sheet1 should be editable
    And the user repeats the selection and edit process several times
    Then the cells in sheet1 should remain editable

