# Cluster: 122
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 122

# Source: AOOTest-688_Cell_Alignment.html
    Scenario: AOOTest-688 Cell Alignment
        Given New a SW ,create a table, input some data in cells, make sure the string length is different.
        When Select one cell and then select 'Table-)Cell Alignment-)Top'
        When Select two cells and then select 'Table-)Cell Alignment-)Center'
        When Select two cells and then select 'Table-)Merge Cells'
        When Select the merged cell and then select 'Table-)Cell Alignment-)Bottom'
        When Select some cells that include the merged cell then select 'Table-)Cell Alignment-)Bottom'
        When Undo/Redo some times
        Then Undo/Redo successfully
