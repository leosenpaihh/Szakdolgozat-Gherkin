# Csoport: 153
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: Cell Comments Management

Background:
Given a new spreadsheet is created

Scenario Outline: Copy and paste cell comments
Given a cell comment is created for a cell and hidden
When the cell is copied
And the cell is pasted into another cell
Then the cell comment should be pasted properly
And repeating this process several times should work
And undoing and redoing several times should perform properly
And saving, closing, and re-opening the file should show the file saved properly

Scenario: Merge and split cells after creating comments
Given cell comments are created for a range of cells
When the cell range is merged
Then the merged cell should contain the comment from the first cell in the range
When the comment is modified
And the merged cell is split
Then the cell comment should remain only on the first cell of the original range
And undoing and redoing several times should perform properly
And saving, closing, and re-opening the file should show the file saved properly

Scenario: Create cell comment for merged cell
Given some cells are merged
When a cell comment is created for the merged cell
Then the cell comment should be created properly
When the merged cell is split
Then the cell comment should move to the first cell of the original range
And undoing and redoing several times should perform properly
And saving, closing, and re-opening the file should show the file saved properly
