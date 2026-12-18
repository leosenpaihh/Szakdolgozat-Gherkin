# Cluster: 123
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 123
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-699_Formula_input_line_open_close.html
Feature: Formula Input Line Functionality

  Background:
    Given a new text document is open

  Scenario: Opening and closing the formula input line using F2
    When I press F2
    Then the formula bar is shown at the top of the document area
    When I press F2 again
    Then the formula bar is closed

  Scenario: Opening and closing the formula input line from the menu
    When I select menu Table - Formula Input Line
    Then the formula bar is shown at the top of the document area
    When I select menu Table - Formula Input Line again
    Then the formula bar is closed

  Scenario: Verifying the formula input line in a table
    When I insert a table and make sure the cursor is in the table
    Then the context-sensitive bar is shown
    Then the formula bar is shown at the top of the document area
    When I click the Cancel button on the formula bar
    Then the formula bar is closed

  Scenario: Using keyboard shortcuts with the formula input line
    When I press '=' in the table
    Then the formula bar is shown at the top of the document area
    When I press ESC
    Then the formula bar is closed

