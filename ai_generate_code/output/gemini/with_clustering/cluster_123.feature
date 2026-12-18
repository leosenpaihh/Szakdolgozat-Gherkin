# Cluster: 123
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 123
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-699_Formula_input_line_open_close.html
Feature: Formula input line toggle functionality

Scenario: Open and close formula bar using keyboard and menu
Given a new text document is opened
When I press F2
Then the formula bar is shown at the top of the document area
When I press F2 again
Then the formula bar is closed
When I select menu Table -> Formula Input Line
Then the formula bar is shown at the top of the document area
When I select menu Table -> Formula Input Line again
Then the formula bar is closed

Scenario: Open and close formula bar while in a table
Given a table is inserted and the cursor is in the table
And the context sensitive bar is shown
Then the formula bar is shown at the top of the document area
When I click the Cancel button on the formula bar
Then the formula bar is closed
When I press = in the table
Then the formula bar is shown at the top of the document area
When I press ESC
Then the formula bar is closed

