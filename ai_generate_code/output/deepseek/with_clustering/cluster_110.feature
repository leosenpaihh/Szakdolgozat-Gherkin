# Cluster: 110
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 110
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-694_Create_Table_in_a_frame.html
Feature: Create Table in a Frame

Scenario: Create a table inside a frame and modify it
  Given a new text document is opened
  When I create a frame by menu Insert->Frame
  And I move the cursor in the frame and create a table
  Then a table is inserted in the section
  When I modify some table properties such as border, column width, text properties, and formatting
  Then the modifications are successfully applied
  When I insert a row and a column
  Then the row and column are inserted successfully
  When I undo twice
  Then the undo is successful

