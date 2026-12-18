# Csoport: 17
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html

Feature: Cell Editability Tests

  Background:
    Given the sample file is open
    And on sheet1, a value is selected for Cell F19

  Scenario Outline: Cell is not locked after switching from validity cell to source cells
    Given I select F14 (Any cell from Cell F14 to F17)
    When I try to enter the edit mode
    Then I verify cells in sheet1 are editable
    And I repeat several times

  Examples:
    | Expected Result |
    |                  |

  Scenario Outline: Cell will not be locked after switching from validity cell to source cells
    Given I select F14 (Any cell from Cell F14 to F17)
    When I try to enter the edit mode
    Then I verify cells in sheet1 are editable
    And I repeat several times

  Examples:
    | Expected Result |
    |                  |
