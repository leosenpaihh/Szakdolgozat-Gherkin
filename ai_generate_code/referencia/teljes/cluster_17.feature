# Cluster: 17
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 17

# Source: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
    Scenario: AOOTest-378 Cell is not locked after switch from validity cell to source cells
        Given Open the sample file
        When On sheet1, select a value for Cell F19
        When Select F14 (Any cell from Cell F14 to F17)
        When Try to enter the edit mode
        Then Verify cells in sheet1 are editable
        When Repeat several times
        Then Ditto

# Source: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
    Scenario: AOOTest-379 Cell will not locked after switch from validity cell to source cells
        Given Open the sample file
        When On sheet1, select a value for Cell F19
        When Select F14 (Any cell from Cell F14 to F17)
        When Try to enter the edit mode
        Then Verify cells in sheet1 are editable
        When Repeat several times
        Then Ditto
