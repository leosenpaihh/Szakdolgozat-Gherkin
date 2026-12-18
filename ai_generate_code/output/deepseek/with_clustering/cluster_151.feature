# Cluster: 151
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 151
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-266_Extend_Cell_Cell_Comments_Create.html
Feature: Create cell comments
  Scenario: Verify that cell comments can be created, modified, hidden, shown, and deleted properly
    Given a new spreadsheet is created
    When the user right-clicks on a cell and chooses 'Create Comment'
    Then an empty cell comment shows with focus in it
    When the user presses Esc to exit
    Then focus moves to the cell and the cell comment is not created
    When the user focuses on a cell and chooses Create -> Comment
    Then an empty cell comment shows with focus in it
    When the user does not input any content and clicks on any other cell
    Then focus moves to the cell and the cell comment is not created
    When the user focuses on a cell and creates a comment
    Then an empty cell comment shows with focus in it
    When the user inputs some contents and presses Esc to exit
    Then the cell comment is created and hidden properly
    When the user creates a cell comment for another cell, inputs some contents, and clicks outside the comment
    Then the cell comment is created and hidden properly
    When the user undoes several times and redoes several times
    Then undo and redo perform properly
    When the user saves and closes the file
    And re-opens the file
    Then the file is saved properly

