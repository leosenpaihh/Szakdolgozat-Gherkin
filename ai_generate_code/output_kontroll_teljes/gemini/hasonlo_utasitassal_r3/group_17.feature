# Csoport: 17
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html

Feature: Cell lock state after switching from validity to source cells

  Scenario Outline: Verify cell editability after switching between validity and source cells
    Given the sample file is open
    And the user is on sheet1
    When the user selects a value for cell F19
    And the user selects cell <target_cell>
    And the user attempts to enter edit mode
    Then the cells in sheet1 should be editable
    And the user repeats the process multiple times
    And the cells in sheet1 should remain editable

    Examples:
      | target_cell |
      | F14         |
      | F15         |
      | F16         |
      | F17         |
