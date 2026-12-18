# Cluster: 150
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 150
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-750_absolute_reference_in_conditional_formating_should_adjust_if_cell_is_moved.html
Feature: Absolute Reference in Conditional Formatting

  Background:
    Given a spreadsheet with the following setup:
      | Cell | Value     |
      | A1   | Input 1  |
      | B1   | =$A1     |

  Scenario: Adjust cell reference in conditional formatting when cell is moved
    When I select cell B1 and open the conditional formatting menu
    Then the B1 style should become Heading 1
    And I insert a new column before column A
    Then the C1 style should remain Heading 1
    And I insert a new column after column A
    Then the C1 style should remain Heading 1

