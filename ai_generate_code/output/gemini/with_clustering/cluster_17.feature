# Cluster: 17
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Cell locking behavior after validity cell interaction

  Background:
    Given the sample file is open

  Scenario Outline: Verify cells remain editable after switching from validity cell to source cell
    Given I select a value for cell F19 on sheet1
    When I select cell <target_cell> on sheet1
    And I try to enter the edit mode <repetition_count> times
    Then the cells on sheet1 should remain editable

    Examples:
      | target_cell | repetition_count |
      | F14         | 1                |
      | F15         | 1                |
      | F16         | 1                |
      | F17         | 1                |
      | F14         | multiple         |