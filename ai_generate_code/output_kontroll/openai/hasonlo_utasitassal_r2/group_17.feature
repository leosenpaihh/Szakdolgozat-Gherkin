# Csoport: 17
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html

Feature: Cell Editability After Switching from Validity to Source Cells

  Background: 
    Given Open the sample file
    And On sheet1, select a value for Cell F19 
    And Select F14 (Any cell from Cell F14 to F17)

  Scenario Outline: Verify cell editability after switching
    When I try to enter the edit mode
    Then Verify cells in sheet1 are editable
    And Repeat several times

  Examples:
    | Expected Result |
    |                  |
    |                  |
    |                  |
    |                  |
    |                  |
    |                  |
    |                  |
    |                  |
    |                  |
    |                  |
    |                  |
