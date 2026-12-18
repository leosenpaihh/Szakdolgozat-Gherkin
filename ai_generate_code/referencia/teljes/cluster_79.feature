# Cluster: 79
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 79

# Source: AOOTest-687_Calculating_the_Sum_of_a_Series_of_Table_Cells.html
    Scenario: AOOTest-687 Calculating the Sum of a Series of Table Cells
        Given New a Text Document
        When Choose Insert - Table, and insert a table with one column and more than one row into a text document.
        When Type a number in each cell of the column, but leave the last cell in the column empty.
        When Place the cursor in the last cell of the column, and then click the Sum icon on the Table Bar
        Then The Formula Bar appears with the entry '=sum'.
        When Click in the first cell of the series you want to sum up, drag to the final cell, and then release.
        Then SW inserts a formula for calculating the sum of the values in the current column.
        When Press Enter, or click Apply in the Formula bar.
        Then The sum of the values in the current column is entered in the cell.
