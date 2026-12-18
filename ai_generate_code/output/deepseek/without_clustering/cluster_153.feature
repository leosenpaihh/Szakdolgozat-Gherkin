# Cluster: 153
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
Feature: Extend Cell Cell Comments CopyPaste
  Scenario: Verify cell comments can be created modified hidden shown deleted properly - copy paste cell comment
    Given New a spreadsheet
    Then New spreadsheet is created
    When Create cell comment for one cell
    Then Cell comment should be created and hid properly
    When Select the cell and copy it
    And Focus on another cell then paste
    Then Cell comment should be pasted properly
    When Repeat steps 2 to 4 several times
    Then Ditto
    When Undo several times then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    And Re-open the file
    Then File should be saved properly

# Source: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
Feature: Cell Comments Merge and Split

  Scenario: Verify cell comments when merging and splitting cells
    Given a new spreadsheet is created
    When I create comments for cells C6 to F8
    Then cell comments should be created
    When I select the cell range C6 to F8 and merge them
    Then selected cells should be merged properly
    And the cell comment of the merged cell should be the one of the first cell in the original cell range
    When I modify the cell comment of the merged cell
    Then the cell comment should be modified
    When I split the merged cell
    Then the cell should be split properly
    And cell comments should be deleted except the one of the first cell in the range
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    Then the file should be saved properly
    When I re-open the file
    Then the file should be saved properly

# Source: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html
Feature: Extend Cell Cell Comments Create For merged cell

Scenario: Create cell comment for merged cell
  Given a new spreadsheet is created
  When some cells are merged
  Then the selected cells should be merged properly
  When focus is on the merged cell and a cell comment is created for it
  Then the cell comment should be created properly
  When the merged cell is split
  Then the merged cell should be properly split and the cell comment moves to the first cell in the original cell range
  When undo is performed several times and redo is performed several times
  Then undo and redo should perform properly
  When the file is saved and closed
  And the file is re-opened
  Then the file should be saved properly

