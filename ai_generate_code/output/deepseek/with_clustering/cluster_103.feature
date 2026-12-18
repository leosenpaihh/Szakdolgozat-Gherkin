# Cluster: 103
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 103
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-686_Calculating_Across_Tables.html
Feature: Calculating across tables

  Scenario: Calculate sum across tables using the Formula Bar
    Given a new a SW
    When I insert two tables, and type numbers in a few cells in both tables
    And I place my cursor in an empty cell in one of the tables
    And I press F2
    And in the Formula Bar, I enter the function that I want to perform, for example, =SUM
    And I click in a cell containing a number, press the plus sign (+), and then click in a different cell containing a number
    And I press Enter
    Then The result should be correctly

