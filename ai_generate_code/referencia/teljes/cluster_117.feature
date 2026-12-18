# Cluster: 117
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 117

# Source: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
    Scenario: AOOTest-355 Data-Subtotals Delete Subtotals on different subtotal ranges in one sheet
        Given Select a cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data -) Subtotals'. And do subtotal on it.
        Then The subtotal result is displayed in hierarchy according to the option specified.
        When Select another cell range and do subtotal on it.
        Then The subtotal result is displayed in hierarchy according to the option specified.
        When Repeat step 2 to do subtotal on each data ranges.
        When Select one range.
        When Use 'Delete' button on 'Subtotals' dialog to delete subtotal on this range.
        Then The subtotal result will be deleted correctly.
        When Use 'Delete' button on 'Subtotals' dialog to delete subtotal on each data range.
        Then The subtotal result will be deleted one by one. And the layered button bar on left side will disappear at last.

# Source: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html
    Scenario: AOOTest-356 Data-Subtotals Do Subtotals on multiple ranges
        Given Select a cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'. And do subtotal on it.
        Then The subtotal result is displayed in hierarchy according to the option specified.
        When Select another cell range .
        When Repeat step 2.
        Then The subtotal result is displayed in hierarchy according to the option specified.
        When Check the layered bar on the left side.
        Then It is shown correctly.
