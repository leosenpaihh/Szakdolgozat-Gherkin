# Cluster: 151
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 151
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-266_Extend_Cell_Cell_Comments_Create.html
Feature: Extend Cell Comments - Create

  Background:
    Given a new spreadsheet is created

  Scenario: Create and manage cell comments
    When I right-click on a cell and choose "Create Comment"
    Then an empty cell comment shows with focus in it
    When I press Esc
    Then focus moves on the cell and no cell comment is created
    When I focus on a cell and choose "Create" then "Comment"
    Then an empty cell comment shows with focus in it
    When I click on any other cell without inputting content
    Then focus moves to the cell and no cell comment is created
    When I focus on a cell and create a comment
    Then an empty cell comment shows with focus in it
    When I input content and press Esc
    Then the cell comment should be created and hidden properly
    When I create a cell comment for another cell, input content, and click outside the comment
    Then the cell comment should be created and hidden properly
    When I perform multiple undo and redo actions
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

