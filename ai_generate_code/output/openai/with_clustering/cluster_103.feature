# Cluster: 103
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 103
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-686_Calculating_Across_Tables.html
Feature: Calculating Across Tables

  Background: 
    Given two tables with numbers in some cells

  Scenario: Perform calculation across tables
    When I place my cursor in an empty cell in one of the tables
    And I press F2
    And I enter the function =SUM in the Formula Bar
    And I click in a cell containing a number
    And I press the plus sign (+)
    And I click in a different cell containing a number
    And I press Enter
    Then the result should be correct

