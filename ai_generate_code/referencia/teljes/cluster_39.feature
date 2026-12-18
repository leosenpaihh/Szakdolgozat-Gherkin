# Cluster: 39
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 39

# Source: AOOTest-264_Extend_Cell_Cell_Comments_Cell_comment_in_Navigator.html
    Scenario: AOOTest-264 Extend Cell Cell Comments Cell comment in Navigator
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Open Navigator.
        Then Navigator opens.
        When Create cell comment for one cell.
        Then Cell comment is created, a '+' icon appears in navigator, near Comments node.
        When Expand Comments node.
        Then A list of all cell comments contained in the spreadsheet appears underneath the Comments node.
        When Create cell comments for some other cells.
        Then Cell comment list in Navigator should update properly.
        When Double-click on one comment in Navigator.
        Then Focus moves on related cell.
        When Repeat step 6 several times.
        Then Ditto.
        When Modify some cell comments.
        Then Cell comments should be modified, and cell comment list in Navigator should update properly.
        When Delete some cell comments.
        Then Cell comments should be deleted, and cell comment list in Navigator should update properly.
        When Delete all contents of some cell comments.
        Then Cell comments should be deleted, and cell comment list in Navigator should update properly.
        When Copy then paste some cell comments.
        Then Cell comments should be properly pasted, and cell comment list in Navigator should update properly.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file.
        Then File should be saved properly.
