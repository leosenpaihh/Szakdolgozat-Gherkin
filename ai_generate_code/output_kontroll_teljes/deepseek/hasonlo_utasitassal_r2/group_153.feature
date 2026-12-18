# Csoport: 153
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: Cell Comments Operations

  Scenario: Copy and paste cell comments
    Given a new spreadsheet is created
    When a cell comment is created for one cell
    And the cell is selected and copied
    And focus is moved to another cell and the content is pasted
    Then the cell comment is pasted properly
    When steps 2 to 4 are repeated several times
    Then the results are consistent
    When undo is performed several times and redo is performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is reopened
    Then the file is saved properly

  Scenario: Merge and split cells after cell comments are created
    Given a new spreadsheet is created
    When comments are created for cells C6 to F8
    Then the cell comments are created
    When the cell range C6 to F8 is selected and merged
    Then the selected cells are merged properly
    And the cell comment of the merged cell is the one from the first cell in the original range
    When the cell comment of the merged cell is modified
    Then the cell comment is modified
    When the merged cell is split
    Then the cell is split properly
    And cell comments are deleted except the one from the first cell in the range
    When undo is performed several times and redo is performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is reopened
    Then the file is saved properly

  Scenario: Create cell comment for a merged cell
    Given a new spreadsheet is created
    When some cells are merged
    Then the selected cells are merged properly
    When focus is placed on the merged cell and a cell comment is created for it
    Then the cell comment is created properly
    When the merged cell is split
    Then the merged cell is split properly
    And the cell comment moves to the first cell in the original cell range
    When undo is performed several times and redo is performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is reopened
    Then the file is saved properly
