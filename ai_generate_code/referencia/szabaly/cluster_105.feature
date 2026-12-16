# Cluster: 105
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 105

# Source: AOOTest-374_Data-Subtotals_UIOptionsDefault_Status.html
    Scenario: AOOTest-374 Data-Subtotals UIOptionsDefault Status
        Given Select the data range. Then select 'Data -) Subtotals'.
        When Shift to the tab page 'Options'.
        When Verify the default status under Groups.
        When Verify the default status under Sort.
        When Verify other check boxes 'Include formats' and 'Custom sort order'.
        Then They are unchecked. And the drop-down list is disabled.
