# Cluster: 153
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Cell Comments Functionality

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Creating and managing cell comments
    When <action>
    Then <expected_result>
    
  Examples:
    | action                                           | expected_result                                      |
    | create cell comment for one cell                | Cell comment should be created and hid properly     |
    | select the cell and copy it                     |                                                    |
    | focus on another cell then paste                | Cell comment should be pasted properly              |
    | repeat steps 2 to 4 several times               | Ditto.                                             |
    | undo several times, then redo several times     | Undo and redo should perform properly               |
    | save and close file                             |                                                    |
    | re-open the file                                 | File should be saved properly                       |

  Scenario: Merging and splitting cells with comments
    When create comments for some cells in a range, say create comments for cells C6~F8
    Then Cell comments should be created
    When select the cell range mentioned above, then merge them
    Then Selected cells should be merged properly, and cell comment of the merged cell should be the one of the first cell in original cell range
    When modify cell comment of the merged cell
    Then Cell comment should be modified
    When split the merged cell
    Then Cell should be split properly, and cell comments were deleted except the one of the first cell in the range
    When undo several times, then redo several times
    Then Undo and redo should perform properly
    When save and close file
    Then  File should be saved properly

  Scenario: Creating a comment for a merged cell
    When merge some cells
    Then Selected cells should be merged properly
    When focus on the merged cell, then create cell comment for it
    Then Cell comment should be created properly
    When split the merged cell
    Then The merged cell should be properly split, cell comment moves to the first cell in original cell range
    When undo several times, then redo several times
    Then Undo and redo should perform properly
    When save and close file
    Then File should be saved properly