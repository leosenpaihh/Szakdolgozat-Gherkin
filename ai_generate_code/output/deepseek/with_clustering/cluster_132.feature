# Cluster: 132
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 132
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-685_Calculate.html
Feature: Calculate table cell content

  Scenario: Verify the basic function of table calculation
    Given a new SW is created and a table is created
    When the user inputs '12+23' in cells
    Then the input is successful
    When the user selects the input string '12+23' and clicks 'Tool->Calculate'
    And moves focus into the next cell and presses 'Ctrl+V' to paste it
    Then the content should be 35
    When the user performs undo and redo several times
    Then undo and redo is successful

