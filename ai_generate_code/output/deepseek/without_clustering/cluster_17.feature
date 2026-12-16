# Cluster: 17
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
Feature: Cell is not locked after switch from validity cell to source cells

Scenario: Verify cells remain editable when switching from validity cell to source cells
  Given the sample file is open
  And I am on sheet1
  When I select a value for Cell F19
  And I select F14 (any cell from Cell F14 to F17)
  And I try to enter the edit mode
  Then I verify cells in sheet1 are editable
  When I repeat several times
  Then I verify cells in sheet1 are editable each time

# Source: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
Feature: Cell will not locked after switch from validity cell to source cells

Scenario: Edit source cells after selecting a validity cell
  Given the sample file is open
  And on sheet1, a value is selected for Cell F19
  When F14 is selected (any cell from Cell F14 to F17)
  And the edit mode is entered
  Then cells in sheet1 are editable
  When the steps are repeated several times
  Then cells in sheet1 remain editable

