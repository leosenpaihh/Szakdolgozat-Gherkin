# Csoport: 153
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: Spreadsheet Cell Comment Functionality

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify cell comment operations during copy and paste
    Given I create a cell comment for a cell
    And I select the cell and copy it
    When I focus on another cell and paste
    Then the cell comment should be pasted properly
    And undo and redo should perform properly
    And the file should be saved and re-opened properly

  Scenario: Verify cell comment behavior during merge and split
    Given I create comments for cells in the range "C6:F8"
    When I merge the selected cell range
    Then the cells should be merged and the comment of the merged cell should be that of the first cell
    And I modify the cell comment of the merged cell
    And I split the merged cell
    Then the cell should be split and comments deleted except for the first cell
    And undo and redo should perform properly
    And the file should be saved and re-opened properly

  Scenario: Verify cell comment creation for merged cells
    Given I merge some cells
    When I focus on the merged cell and create a cell comment
    Then the cell comment should be created properly
    And I split the merged cell
    Then the cell comment should move to the first cell in the original range
    And undo and redo should perform properly
    And the file should be saved and re-opened properly
