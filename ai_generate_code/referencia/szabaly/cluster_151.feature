# Cluster: 151
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 151

# Source: AOOTest-266_Extend_Cell_Cell_Comments_Create.html
    Scenario: AOOTest-266 Extend Cell Cell Comments Create
        Given New a spreadsheet.
        When Right-click on a cell, then choose 'Create Comment'.
        When Press Esc to exit.
        When Focus on a cell, then choose Create -) Comment.
        When Do not input any content, click on any other cells.
        When Focus on a cell, then create comment.
        When Input some contents, then press Esc to exit.
        When Create cell comment for another cell, input some contents, then click outside the comment.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file.
        Then File should be saved properly.
