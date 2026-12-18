# Cluster: 185
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 185

# Source: AOOTest-711_Extend_Cell_Create_Cell_Basic_Entire_row.html
    Scenario: AOOTest-711 Extend Cell Create Cell Basic Entire row
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input some data into a range, then focus on one cell in the range.
        Then Data are input.
        When Create new cells,
        Then Create Cells dialog prompts.
        When Select 'Entire row', then click OK button.
        Then An empty row is inserted.
        When Input some data into a range, then select some cells in the range. Say, select a m-row * n-column range.
        Then Data are input, and cell range is selected.
        When Repeat steps 3 and 4 to create new cells.
        Then M empty rows are inserted.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
