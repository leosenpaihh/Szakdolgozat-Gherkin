# Csoport: 17
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html

Feature: Cell Editability after Switching from Validity to Source Cells

  Background:
    Given the sample file is opened
    And a value is selected for Cell F19 on sheet1
    And F14 (Any cell from Cell F14 to F17) is selected

  Scenario Outline: Verify cells in sheet1 are editable after switching
    When trying to enter the edit mode
    Then cells in sheet1 should be editable

  Examples:
    | Expected Result          |
    | Verify cells in sheet1 are editable |
    | Ditto                    |
    |                           |
    |                           |
    |                           |
    |                           |
