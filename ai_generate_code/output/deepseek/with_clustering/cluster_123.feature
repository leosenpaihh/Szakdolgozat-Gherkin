# Cluster: 123
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 123
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-699_Formula_input_line_open_close.html
Feature: Formula input line open close

Scenario: Open and close the formula input line
  Given a new a Text Document
  When the user presses F2
  Then the formula bar is shown at the top of the document area
  When the user presses F2 again
  Then the formula bar is closed
  When the user selects menu Table->Formula Input Line
  Then the formula bar is shown at the top of the document area
  When the user selects menu Table->Formula Input Line again
  Then the formula bar is closed
  When the user inserts a table and makes sure the cursor is in the table
  And makes sure the context sensitive bar is shown
  Then the formula bar is shown at the top of the document area
  When the user clicks the cancel button on the formula bar
  Then the formula bar is closed
  When the user presses '=' in the table
  Then the formula bar is shown at the top of the document area
  When the user presses ESC
  Then the formula bar is closed

