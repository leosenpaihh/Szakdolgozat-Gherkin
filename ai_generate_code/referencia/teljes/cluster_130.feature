# Cluster: 130
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 130

# Source: AOOTest-712_Extend_Cell_Delete_Cell_Boundary_Column.html
    Scenario: AOOTest-712 Extend Cell Delete Cell Boundary Column
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input data into a cell (say AMJ2) in last column (AMJ), then select it.
        Then Data is input and cell is selected.
        When Create new cells,
        Then Delete Cells dialog prompts.
        When Select 'Shift cells left', then click OK button.
        Then Selected cell is deleted.
        When Input data into some cells in last column, create cell comments for some cells in last column, change text * cell properties of some cells in last column.
        Then Operations should be properly done.
        When Select a range near the last column (last column can be covered).
        Then Cells should be selected.
        When Repeat steps 3 and 4 to delete cells.
        Then Selected cells should be deleted.
        When Repeat steps 2 to 7, select 'Entire column' while deleting new cells.
        Then Specific cells should be deleted.
