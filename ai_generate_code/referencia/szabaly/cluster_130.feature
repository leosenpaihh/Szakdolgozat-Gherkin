# Cluster: 130
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 130

# Source: AOOTest-712_Extend_Cell_Delete_Cell_Boundary_Column.html
    Scenario: AOOTest-712 Extend Cell Delete Cell Boundary Column
        Given New a spreadsheet.
        When Input data into a cell (say AMJ2) in last column (AMJ), then select it.
        When Create new cells,
        When Select 'Shift cells left', then click OK button.
        When Input data into some cells in last column, create cell comments for some cells in last column, change text * cell properties of some cells in last column.
        When Select a range near the last column (last column can be covered).
        When Repeat steps 3 and 4 to delete cells.
        When Repeat steps 2 to 7, select 'Entire column' while deleting new cells.
        Then Specific cells should be deleted.
