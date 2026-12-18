# Cluster: 150
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 150
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-750_absolute_reference_in_conditional_formating_should_adjust_if_cell_is_moved.html
Feature: Absolute reference in conditional formatting should adjust if cell is moved

  Scenario: Verify conditional formatting reference adjustment when columns are inserted
    Given a new spreadsheet
    And the user enters "Input 1" in cell A1
    And the user sets a conditional format in cell B1 with the formula "=$A1" resulting in "Heading 1" style
    When the user inserts a new column before column A
    Then the style of cell C1 should remain "Heading 1"
    When the user inserts a new column after column A
    Then the style of cell C1 should remain "Heading 1"

