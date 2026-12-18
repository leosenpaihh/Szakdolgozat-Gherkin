# Csoport: 17
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html

Feature: Cell locking after switching from validity cell to source cells

  Scenario: Cell is not locked after switching from validity cell to source cells (AOOTest-378)
    Given the sample file is open
    When on sheet1 I select a value for Cell F19
    And I select F14 (any cell from Cell F14 to F17)
    And I try to enter the edit mode
    Then cells in sheet1 are editable
    When I repeat several times
    Then cells in sheet1 are editable

  Scenario: Cell will not be locked after switching from validity cell to source cells (AOOTest-379)
    Given the sample file is open
    When on sheet1 I select a value for Cell F19
    And I select F14 (any cell from Cell F14 to F17)
    And I try to enter the edit mode
    Then cells in sheet1 are editable
    When I repeat several times
    Then cells in sheet1 are editable
