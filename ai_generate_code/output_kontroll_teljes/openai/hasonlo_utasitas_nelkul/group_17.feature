# Csoport: 17
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html

Feature: Cell Editing in Sheets

  Background:
    Given the sample file is opened

  Scenario: Cell is not locked after switching from validity cell to source cells
    When on sheet1, I select a value for Cell F19
    And I select F14 (Any cell from Cell F14 to F17)
    Then I try to enter the edit mode
    And I verify cells in sheet1 are editable
    And I repeat several times

  Scenario: Cell will not be locked after switching from validity cell to source cells
    When on sheet1, I select a value for Cell F19
    And I select F14 (Any cell from Cell F14 to F17)
    Then I try to enter the edit mode
    And I verify cells in sheet1 are editable
    And I repeat several times
