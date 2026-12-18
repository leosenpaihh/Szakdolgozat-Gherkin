# Cluster: 153
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 153

# Source: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
    Scenario: AOOTest-265 Extend Cell Cell Comments CopyPaste
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Create cell comment for one cell.
        Then Cell comment should be created and hid properly.
        When Select the cell and copy it.
        When Focus on another cell then paste.
        Then Cell comment should be pasted properly.
        When Repeat steps 2 to 4 several times.
        Then Ditto.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file.
        Then File should be saved properly.

# Source: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
    Scenario: AOOTest-268 Extend Cell Cell Comments Create Merge  split cell after comment created
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Create comments for some cells in a range, say create comments for cells C6~F8.
        Then Cell comments should be created.
        When Select the cell range mentioned in step 2, then merge them.
        Then Selected cells should be merged properly, and cell comment of the merged cell should be the one of the first cell in original cell range.
        When Modify cell comment of the merged cell.
        Then Cell comment should be modified.
        When Split the merged cell.
        Then Cell should be split properly, and cell comments were deleted except the one of the first cell in the range.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file.
        Then File should be saved properly.

# Source: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html
    Scenario: AOOTest-267 Extend Cell Cell Comments Create For merged cell
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Merge some cells.
        Then Selected cells should be merged properly.
        When Focus on the merged cell, then create cell comment for it.
        Then Cell comment should be created properly.
        When Split the merged cell.
        Then The merged cell should be properly split, cell comment moves to the first cell in original cell range.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file.
        Then File should be saved properly.
