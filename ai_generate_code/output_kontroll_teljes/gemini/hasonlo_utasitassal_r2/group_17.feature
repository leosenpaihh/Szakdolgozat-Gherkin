# Csoport: 17
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html

Feature: Cell locking behavior after validity cell interaction

  Background:
    Given the sample file is open

  Scenario Outline: Verify cells remain editable after switching from validity cell to source cell
    Given I select a value for cell F19 on sheet1
    When I select cell <target_cell>
    And I try to enter edit mode
    Then cells in sheet1 should be editable
    And repeating the action multiple times should result in cells remaining editable

    Examples:
      | target_cell |
      | F14         |
      | F15         |
      | F16         |
      | F17         |
