# Cluster: 153
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
Feature: Extend Cell Comments Copy Paste

  Scenario: Verify that cell comments can be copied and pasted properly
    Given a new spreadsheet
    When I create a cell comment for a cell
    Then the cell comment should be created and hidden properly
    When I select the cell and copy it
    And I focus on another cell and paste
    Then the cell comment should be pasted properly
    When I repeat the copy and paste process several times
    Then the cell comments should be pasted properly
    When I perform undo several times
    And I perform redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

# Source: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
Feature: Cell Comments Management

  Scenario: Verify cell comments behavior after merging and splitting cells
    Given a new spreadsheet is created
    When I create comments for cells in the range C6 through F8
    Then cell comments should be created
    When I select the cell range C6 through F8 and merge them
    Then the selected cells should be merged properly
    And the merged cell should contain the comment of the first cell in the original range
    When I modify the comment of the merged cell
    Then the cell comment should be modified
    When I split the merged cell
    Then the cell should be split properly
    And cell comments should be deleted except for the one belonging to the first cell in the range
    When I perform undo several times
    And I perform redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

# Source: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html
Feature: Extend Cell Comments for merged cells

  Scenario: Verify that cell comments can be created, modified, hidden, shown, and deleted for merged cells
    Given a new spreadsheet is created
    When I merge some cells
    Then the selected cells should be merged properly
    When I focus on the merged cell
    And I create a cell comment for the merged cell
    Then a cell comment should be created properly
    When I split the merged cell
    Then the merged cell should be properly split
    And the cell comment should move to the first cell in the original cell range
    When I undo several times
    And I redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

