# Cluster: 150
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 150
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-750_absolute_reference_in_conditional_formating_should_adjust_if_cell_is_moved.html
Feature: Absolute reference in conditional formatting should adjust if cell is moved

  Scenario: AOOTest-750 absolute reference in conditional formatting should adjust if cell is moved
    Given a new spreadsheet is created
    When Input 1 is entered in cell A1
    And Input =$A1 is entered in cell B1
    And cell B1 is selected
    And menu Format -> Conditional Formatting is selected
    Then the B1 style becomes Heading 1
    When a new column is inserted before column A
    Then the C1 style remains Heading 1
    When a new column is inserted after column A
    Then the C1 style remains Heading 1

