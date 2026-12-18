# Csoport: 17
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html

Feature: Cell Edit Mode Verification

  Background: 
    Given the sample file is opened

  Scenario: Cell is not locked after switch from validity cell to source cells
    When on sheet1, select a value for Cell F19 
    And select F14 (Any cell from Cell F14 to F17)
    And try to enter the edit mode
    Then verify cells in sheet1 are editable
    And repeat several times

  Scenario: Cell will not be locked after switch from validity cell to source cells
    When on sheet1, select a value for Cell F19 
    And select F14 (Any cell from Cell F14 to F17)
    And try to enter the edit mode
    Then verify cells in sheet1 are editable
    And repeat several times
