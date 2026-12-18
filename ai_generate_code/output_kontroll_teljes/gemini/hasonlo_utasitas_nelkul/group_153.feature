# Csoport: 153
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: Cell comment functionality in spreadsheet

  Background:
    Given a new spreadsheet is created

  Scenario: Copy and paste cell comments
    When I create a cell comment for a cell
    Then the cell comment should be created and hidden properly
    When I select the cell and copy it
    And I focus on another cell and paste
    Then the cell comment should be pasted properly
    When I repeat the creation and copy-paste steps several times
    And I perform multiple undo and redo actions
    Then the actions should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

  Scenario: Merge and split cells after creating cell comments
    When I create comments for cells in the range C6 to F8
    Then cell comments should be created
    When I select the range and merge them
    Then the cells should be merged properly
    And the cell comment of the merged cell should be the one from the first cell in the range
    When I modify the cell comment of the merged cell
    Then the cell comment should be modified
    When I split the merged cell
    Then the cell should be split properly
    And cell comments should be deleted except the one of the first cell in the range
    When I perform multiple undo and redo actions
    Then the actions should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

  Scenario: Create cell comment for merged cell
    When I merge some cells
    Then the selected cells should be merged properly
    When I focus on the merged cell and create a cell comment
    Then the cell comment should be created properly
    When I split the merged cell
    Then the merged cell should be properly split
    And the cell comment should move to the first cell in the original cell range
    When I perform multiple undo and redo actions
    Then the actions should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly
