# Cluster: 132
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 132
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-685_Calculate.html
Feature: Verify the basic function of table calculation

Scenario: Verify the basic function of table calculation
Given I have a new sheet
And I create a table
When I input '12+23' into a cell
And I select the input string '12+23'
And I click 'Tool->Calculate'
And I move focus into the next cell
And I press 'Ctrl+V' to paste the result
Then the content of the cell should be 35
And I perform Undo and Redo operations
Then Undo/Redo should be successful

