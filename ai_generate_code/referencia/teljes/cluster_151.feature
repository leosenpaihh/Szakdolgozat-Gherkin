# Cluster: 151
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 151

# Source: AOOTest-266_Extend_Cell_Cell_Comments_Create.html
    Scenario: AOOTest-266 Extend Cell Cell Comments Create
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Right-click on a cell, then choose 'Create Comment'.
        Then An empty cell comment shows, with focus in it.
        When Press Esc to exit.
        Then Focus moves on the cell, and cell comment is not created.
        When Focus on a cell, then choose Create -) Comment.
        Then An empty cell comment shows, with focus in it.
        When Do not input any content, click on any other cells.
        Then Focus moves to the cell, and cell comment is not created.
        When Focus on a cell, then create comment.
        Then An empty cell comment shows, with focus in it.
        When Input some contents, then press Esc to exit.
        Then Cell comment should be created and hid properly.
        When Create cell comment for another cell, input some contents, then click outside the comment.
        Then Cell comment should be created and hid properly.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file.
        Then File should be saved properly.
