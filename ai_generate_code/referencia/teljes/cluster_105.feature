# Cluster: 105
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 105

# Source: AOOTest-374_Data-Subtotals_UIOptionsDefault_Status.html
    Scenario: AOOTest-374 Data-Subtotals UIOptionsDefault Status
        Given Select the data range. Then select 'Data -) Subtotals'.
        Then The 'Subtotals' dialog appears.
        When Shift to the tab page 'Options'.
        When Verify the default status under Groups.
        Then Only the check box 'Pre-sort area according to groups' is checked. Others are unchecked.
        When Verify the default status under Sort.
        Then The radio button 'Ascending' is checked as default.
        When Verify other check boxes 'Include formats' and 'Custom sort order'.
        Then They are unchecked. And the drop-down list is disabled.
