# Csoport: 17
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html

Feature: Cell locking behavior when switching from validity cells to source cells

Scenario: Cell is not locked after switch from validity cell to source cells
Given the sample file is open
When I select a value for Cell F19 on sheet1
And I select a cell from the range F14 to F17
And I try to enter edit mode
Then the cells in sheet1 should be editable
And the action is repeated several times with the same result

Scenario: Cell will not be locked after switch from validity cell to source cells
Given the sample file is open
When I select a value for Cell F19 on sheet1
And I select a cell from the range F14 to F17
And I try to enter edit mode
Then the cells in sheet1 should be editable
And the action is repeated several times with the same result
