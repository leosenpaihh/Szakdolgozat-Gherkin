# Cluster: 169
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 169

# Source: AOOTest-684_AutoFit_-_Row.html
    Scenario: AOOTest-684 AutoFit - Row
        Given New a Text Document
        When Create a table, input some data in cells, make sure the string length is different.
        When Change row height, select menu Table-)AutoFit-)Optimal Row Height
        Then The row height is adjusted to match the contents of the cell
        When Undo/Redo
        Then Successfully
        When Change some rows height and then select them
        When select menu Table-)AutoFit-)Distribute Rows Equally
        Then Adjusts the height of the selected rows to match the height of the tallest row in the selection.

# Source: AOOTest-682_AutoFit_-_Column.html
    Scenario: AOOTest-682 AutoFit - Column
        Given New a Text Document
        When Create a table, input some data in cells, make sure the string length is different
        When Change column width, select menu Table-)AutoFit-)Optimal Column Width
        Then The column width is adjusted to match the contents of the cell
        When Undo/Redo
        Then Successfully
        When Change some column width and then select them
        When Select menu Table-)AutoFit-)Distribute Columns Evenly
        Then Adjusts the width of the selected columns to match the width of the widest column in the selection. The total width of the table can not exceed the width of the page
