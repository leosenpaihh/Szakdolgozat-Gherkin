# Cluster: 153
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Cell comment management in spreadsheet

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify cell comment operations
    Given I perform "<Action>"
    Then the result should be "<Expected Result>"
    And I can save, close, and re-open the file to verify persistence

    Examples:
      | Action | Expected Result |
      | Create cell comment for one cell | Cell comment is created and hidden properly |
      | Copy cell with comment and paste to another cell | Cell comment is pasted properly |
      | Undo and redo actions | Undo and redo perform properly |

  Scenario: Merge and split cells after creating comments
    Given I create comments for cells C6 to F8
    When I merge the cell range C6:F8
    Then the merged cell contains the comment from the first cell
    When I modify the cell comment of the merged cell
    Then the comment is modified
    When I split the merged cell
    Then the comments are deleted except for the first cell
    And undo and redo perform properly
    And the file is saved and re-opened correctly

  Scenario: Create cell comment for merged cell
    Given I merge some cells
    When I create a cell comment for the merged cell
    Then the cell comment is created properly
    When I split the merged cell
    Then the cell comment moves to the first cell in the original range
    And undo and redo perform properly
    And the file is saved and re-opened correctly