# Cluster: 153
# Referencia: szabalyalapu
# Tesztesetek száma: 3

Feature: Cluster 153

# Source: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
    Scenario: AOOTest-265 Extend Cell Cell Comments CopyPaste
        Given New a spreadsheet.
        When Create cell comment for one cell.
        When Select the cell and copy it.
        When Focus on another cell then paste.
        When Repeat steps 2 to 4 several times.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file.
        Then File should be saved properly.

# Source: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
    Scenario: AOOTest-268 Extend Cell Cell Comments Create Merge  split cell after comment created
        Given New a spreadsheet.
        When Create comments for some cells in a range, say create comments for cells C6~F8.
        When Select the cell range mentioned in step 2, then merge them.
        When Modify cell comment of the merged cell.
        When Split the merged cell.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file.
        Then File should be saved properly.

# Source: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html
    Scenario: AOOTest-267 Extend Cell Cell Comments Create For merged cell
        Given New a spreadsheet.
        When Merge some cells.
        When Focus on the merged cell, then create cell comment for it.
        When Split the merged cell.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file.
        Then File should be saved properly.
