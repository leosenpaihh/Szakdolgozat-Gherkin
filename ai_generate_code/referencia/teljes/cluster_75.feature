# Cluster: 75
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 75

# Source: AOOTest-715_Extend_Fill_Direction_Left.html
    Scenario: AOOTest-715 Extend Fill Direction Left
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Select some cells in one column, then choose 'Edit -) Fill'.
        Then Left menu item should be disabled.
        When Input data, texts into some cells (in one column, or several columns), then select a range that covers these cells.
        Then Contents are input properly.
        When Choose 'Edit -) Fill -) Left'.
        Then Selected range is properly filled - contents of the far right cells are copied into those to the left, original contents in those cells are overwritten.
        When Repeat steps 3 and 4 several times, try different contents and different cell ranges.
        Then Ditto.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file.
        Then Filled contents should be saved properly.

# Source: AOOTest-716_Extend_Fill_Direction_Up.html
    Scenario: AOOTest-716 Extend Fill Direction Up
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Select some cells in one row, then choose 'Edit -) Fill'.
        Then Up menu item should be disabled.
        When Input data, texts into some cells (in one row, or several rows), then select a range that covers these cells.
        Then Contents are input properly.
        When Choose 'Edit -) Fill -) Up'.
        Then Selected range is properly filled - contents of the bottom most cells are copied into those selected above, original contents in those cells are overwritten.
        When Repeat steps 3 and 4 several times, try different contents, and different cell ranges.
        Then Ditto.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file.
        Then Filled contents should be saved properly.
