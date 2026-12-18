# Cluster: 122
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 122

# Source: AOOTest-688_Cell_Alignment.html
    Scenario: AOOTest-688 Cell Alignment
        Given New a SW ,create a table, input some data in cells, make sure the string length is different.
        When Select one cell and then select 'Table-)Cell Alignment-)Top'
        Then The Content's alignment should be changed to Top successfully.
        When Select two cells and then select 'Table-)Cell Alignment-)Center'
        Then The Content's alignment should be changed to Center successfully.
        When Select two cells and then select 'Table-)Merge Cells'
        Then The two cells merge to one cell successfully
        When Select the merged cell and then select 'Table-)Cell Alignment-)Bottom'
        Then The Content's alignment should be changed to Bottom successfully.
        When Select some cells that include the merged cell then select 'Table-)Cell Alignment-)Bottom'
        Then All cell's content alignment should be changed to Bottom successfully.
        When Undo/Redo some times
        Then Undo/Redo successfully
