# Cluster: 110
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 110
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-694_Create_Table_in_a_frame.html
Feature: Create Table in a frame

Scenario: Create and modify a table in a frame
Given a new text document
When I create a frame via the menu Insert then Frame
And I move the cursor into the frame
And I create a table
Then a table is inserted in the section
When I modify table properties including border, column width, text properties, and formatting
Then the table properties are modified successfully
When I insert a row or column
Then the row or column is inserted successfully
When I perform undo twice
Then the actions are undone successfully

