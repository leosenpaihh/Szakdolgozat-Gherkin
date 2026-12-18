# Cluster: 153
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Cell Comments Management

  Background:
    Given a new spreadsheet is created

  Scenario: Copy and paste cell comments
    When I create a cell comment for one cell
    Then the cell comment should be created and hidden properly
    When I select the cell and copy it
    And I focus on another cell and paste
    Then the cell comment should be pasted properly
    When I repeat the create, copy, and paste steps several times
    Then each cell comment should be created and pasted properly
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

  Scenario Outline: Merge and split cells after cell comments are created
    When I create comments for cells <range>
    Then the cell comments should be created
    When I select the cell range <range> and merge them
    Then the selected cells should be merged properly
    And the cell comment of the merged cell should be the one from the first cell in the original range
    When I modify the cell comment of the merged cell
    Then the cell comment should be modified
    When I split the merged cell
    Then the cell should be split properly
    And cell comments should be deleted except the one from the first cell in the range
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly
    Examples:
      | range |
      | C6~F8 |

  Scenario: Create cell comment for a merged cell
    When I merge some cells
    Then the selected cells should be merged properly
    When I focus on the merged cell and create a cell comment for it
    Then the cell comment should be created properly
    When I split the merged cell
    Then the merged cell should be properly split
    And the cell comment should move to the first cell in the original cell range
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly