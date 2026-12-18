# Csoport: 17
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html

Feature: Cell Editability After Switching From Validity Cell to Source Cells

  Background:
    Given the sample file is opened
    And on sheet1, a value is selected for Cell F19
    
  Scenario Outline: Verify cell editability after switching from validity cell to source cells
    When a cell from F14 to F17 is selected
    And enter edit mode
    Then the cells in sheet1 should be editable
    And repeat several times

  Examples:
    | Expected Result |
    |                  |
    | Ditto           |
