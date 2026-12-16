# Cluster: 39
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 39

# Source: AOOTest-264_Extend_Cell_Cell_Comments_Cell_comment_in_Navigator.html
    Scenario: AOOTest-264 Extend Cell Cell Comments Cell comment in Navigator
        Given New a spreadsheet.
        When Open Navigator.
        When Create cell comment for one cell.
        When Expand Comments node.
        When Create cell comments for some other cells.
        When Double-click on one comment in Navigator.
        When Repeat step 6 several times.
        When Modify some cell comments.
        When Delete some cell comments.
        When Delete all contents of some cell comments.
        When Copy then paste some cell comments.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file.
        Then File should be saved properly.
