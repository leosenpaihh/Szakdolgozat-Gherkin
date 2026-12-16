# Cluster: 185
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 185

# Source: AOOTest-711_Extend_Cell_Create_Cell_Basic_Entire_row.html
    Scenario: AOOTest-711 Extend Cell Create Cell Basic Entire row
        Given New a spreadsheet.
        When Input some data into a range, then focus on one cell in the range.
        When Create new cells,
        When Select 'Entire row', then click OK button.
        When Input some data into a range, then select some cells in the range. Say, select a m-row * n-column range.
        When Repeat steps 3 and 4 to create new cells.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
