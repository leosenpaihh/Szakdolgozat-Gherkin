# Cluster: 151
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 151
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-266_Extend_Cell_Cell_Comments_Create.html
Feature: Verify cell comments functionality

  Background:
    Given a new spreadsheet is created

  Scenario: Create a cell comment
    When I right-click on a cell and choose 'Create Comment'
    Then an empty cell comment should show with focus in it

  Scenario: Cancel cell comment creation with Esc
    When I press Esc
    Then focus should move on the cell and the cell comment should not be created

  Scenario: Create comment and not input content
    Given I focus on a cell
    When I choose 'Create Comment'
    Then an empty cell comment should show with focus in it
    When I do not input any content and click on any other cells
    Then focus should move to the cell and the cell comment should not be created

  Scenario: Create comment and input content
    Given I focus on a cell
    When I create a comment
    Then an empty cell comment should show with focus in it
    When I input some contents and then press Esc
    Then the cell comment should be created and hidden properly

  Scenario: Create and hide another cell comment
    Given I create a cell comment for another cell
    When I input some contents and then click outside the comment
    Then the cell comment should be created and hidden properly

  Scenario: Undo and redo actions
    When I undo several times
    Then undo should perform properly
    When I redo several times
    Then redo should perform properly

  Scenario: Save and re-open the file
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

