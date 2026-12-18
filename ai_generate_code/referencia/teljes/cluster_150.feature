# Cluster: 150
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 150

# Source: AOOTest-750_absolute_reference_in_conditional_formating_should_adjust_if_cell_is_moved.html
    Scenario: AOOTest-750 absolute reference in conditional formating should adjust if cell is moved
        Given New a SC
        When Input 1 in A1
        When Input =$A1 in B1
        When Select B1,select menu Format-)Conditional Formatting...
        Then The B1 style become Heading 1
        When Insert a new column before column A
        Then The C1 style remain Heading 1
        When Insert a new column after column A
        Then The C1 style remain Heading 1
