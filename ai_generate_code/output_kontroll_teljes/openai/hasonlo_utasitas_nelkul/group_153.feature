# Csoport: 153
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: Cell Comments Management

  Background:
    Given a new spreadsheet is created

  Scenario: Copying and pasting cell comments
    When I create a cell comment for one cell
    Then the cell comment should be created and hid properly
    When I select the cell and copy it
    When I focus on another cell then paste
    Then the cell comment should be pasted properly
    When I repeat the previous steps several times
    Then the same results should be observed
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    When I re-open the file
    Then the file should be saved properly

  Scenario: Merging and splitting cells after creating comments
    When I create comments for some cells in a range, say create comments for cells C6~F8
    Then the cell comments should be created
    When I select the cell range and merge them
    Then the selected cells should be merged properly
    And the cell comment of the merged cell should be the one of the first cell in the original cell range
    When I modify the cell comment of the merged cell
    Then the cell comment should be modified
    When I split the merged cell
    Then the cell should be split properly
    And cell comments should be deleted except the one of the first cell in the range
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    When I re-open the file
    Then the file should be saved properly

  Scenario: Creating a comment for a merged cell
    When I merge some cells
    Then the selected cells should be merged properly
    When I focus on the merged cell, then create a cell comment for it
    Then the cell comment should be created properly
    When I split the merged cell
    Then the merged cell should be properly split
    And the cell comment should move to the first cell in the original cell range
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    When I re-open the file
    Then the file should be saved properly
