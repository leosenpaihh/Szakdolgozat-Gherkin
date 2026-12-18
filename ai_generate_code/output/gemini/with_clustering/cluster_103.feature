# Cluster: 103
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 103
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-686_Calculating_Across_Tables.html
Feature: Calculating Across Tables

Scenario: Calculating a sum across two tables
Given a new document is opened
When I insert two tables
And I type numbers into cells in both tables
And I place my cursor in an empty cell in one of the tables
And I press F2
And I enter a sum function in the Formula Bar
And I click in a cell containing a number
And I press the plus sign
And I click in a different cell containing a number
And I press Enter
Then the result should be correctly calculated

