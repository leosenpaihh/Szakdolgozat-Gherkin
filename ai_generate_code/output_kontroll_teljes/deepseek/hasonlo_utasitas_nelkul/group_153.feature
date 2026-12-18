# Csoport: 153
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: Cell Comments

  Scenario: Copy and paste cell comments
    Given a new spreadsheet is created
    When a cell comment is created for one cell
    Then the cell comment should be created and hidden properly
    When the cell is selected and copied
    And focus is set on another cell and pasted
    Then the cell comment should be pasted properly
    When steps 2 to 4 are repeated several times
    Then the results should be the same
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is reopened
    Then the file should be saved properly

  Scenario: Merge then split cells after cell comments are created
    Given a new spreadsheet is created
    When comments are created for some cells in a range, for example cells C6 to F8
    Then cell comments should be created
    When the cell range mentioned in step 2 is selected and merged
    Then the selected cells should be merged properly
    And the cell comment of the merged cell should be the one of the first cell in the original cell range
    When the cell comment of the merged cell is modified
    Then the cell comment should be modified
    When the merged cell is split
    Then the cell should be split properly
    And cell comments should be deleted except the one of the first cell in the range
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is reopened
    Then the file should be saved properly

  Scenario: Create cell comment for a merged cell
    Given a new spreadsheet is created
    When some cells are merged
    Then the selected cells should be merged properly
    When focus is set on the merged cell and a cell comment is created for it
    Then the cell comment should be created properly
    When the merged cell is split
    Then the merged cell should be properly split
    And the cell comment should move to the first cell in the original cell range
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is reopened
    Then the file should be saved properly
