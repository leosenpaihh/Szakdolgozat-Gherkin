# Cluster: 75
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 75

# Source: AOOTest-715_Extend_Fill_Direction_Left.html
    Scenario: AOOTest-715 Extend Fill Direction Left
        Given New a spreadsheet.
        When Select some cells in one column, then choose 'Edit -) Fill'.
        When Input data, texts into some cells (in one column, or several columns), then select a range that covers these cells.
        When Choose 'Edit -) Fill -) Left'.
        When Repeat steps 3 and 4 several times, try different contents and different cell ranges.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file.
        Then Filled contents should be saved properly.

# Source: AOOTest-716_Extend_Fill_Direction_Up.html
    Scenario: AOOTest-716 Extend Fill Direction Up
        Given New a spreadsheet.
        When Select some cells in one row, then choose 'Edit -) Fill'.
        When Input data, texts into some cells (in one row, or several rows), then select a range that covers these cells.
        When Choose 'Edit -) Fill -) Up'.
        When Repeat steps 3 and 4 several times, try different contents, and different cell ranges.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file.
        Then Filled contents should be saved properly.
