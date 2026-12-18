# Cluster: 153
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
Feature: Cell Comments Management

  Background: 
    Given a new spreadsheet is created

  Scenario: Copy and paste cell comments
    When I create a cell comment for one cell
    Then the cell comment should be created and hid properly
    
    When I select the cell and copy it
    When I focus on another cell then paste
    Then the cell comment should be pasted properly

    When I repeat the steps 2 to 4 several times
    Then the cell comment should be pasted properly
    
    When I undo several times
    When I redo several times
    Then the undo and redo should perform properly

    When I save and close the file
    When I re-open the file
    Then the file should be saved properly

# Source: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
Feature: Cell Comments Management in Spreadsheet

  Background:
    Given a new spreadsheet is created

  Scenario: Create, modify, hide, show, and delete cell comments after merging and splitting cells
    When comments are created for cells in the range C6 to F8
    Then cell comments should be created

    When the cell range C6 to F8 is selected and merged
    Then selected cells should be merged properly
    And the cell comment of the merged cell should be the one of the first cell in the original cell range

    When the cell comment of the merged cell is modified
    Then the cell comment should be modified

    When the merged cell is split
    Then the cell should be split properly
    And cell comments should be deleted except the one of the first cell in the range

    When several undo operations are performed followed by several redo operations
    Then undo and redo should perform properly

    When the file is saved and closed
    Then the file should be saved properly

    When the file is re-opened
    Then the file should be accessible

# Source: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html
Feature: Cell Comments for Merged Cells

  Background:
    Given a new spreadsheet is created
    And some cells are merged

  Scenario: Create and manage cell comments on a merged cell
    When I focus on the merged cell
    And I create a cell comment for it
    Then the cell comment should be created properly

    When I split the merged cell
    Then the merged cell should be properly split
    And the cell comment moves to the first cell in the original cell range

    When I undo several times
    And I redo several times
    Then undo and redo should perform properly

    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

