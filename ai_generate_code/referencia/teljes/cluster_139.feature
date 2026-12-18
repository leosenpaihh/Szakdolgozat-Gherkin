# Cluster: 139
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 139

# Source: AOOTest-372_Data-Subtotals_Restore_Defaults.html
    Scenario: AOOTest-372 Data-Subtotals Restore Defaults
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When Change the setting.(Change the selection or input value or check/uncheck the check box)
        When Click the button 'Restore Defaults'.
        Then It will restore the setting to the initial status before you modify it.
        When Shift to the '2nd Group' tab page.
        When Repeat step 3-4.
        Then It will restore the setting to the initial status before you modify it.
        When Shift to the '3rd Group' tab page.
        When Repeat step 3-4.
        Then It will restore the setting to the initial status before you modify it.
        When Shift to the 'Options' tab page.
        When Repeat step 3-4.
        Then It will restore the setting to the initial status before you modify it.
