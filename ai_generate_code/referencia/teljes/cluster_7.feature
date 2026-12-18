# Cluster: 7
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 7

# Source: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
    Scenario: AOOTest-354 Data-Subtotals Calculate subtotals for No column selected
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When Make sure there is no check box checked in box 'Calculate subtotals for' in any tab page.
        When Click 'OK' button.
        Then There is no subtotal results. But the data are sorted according to the values in the column of which label is selected in combo box Group by.
        When Press Ctrl_Z to Undo it.
        Then It works successfully.
        When Repeat step 2,3.
        When Uncheck the 'Pre-sort area according to groups' on 'Options' tab page.
        When Click 'OK' button.
        Then There is no subtotal results. And the data are not sorted.

# Source: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
    Scenario: AOOTest-369 Data-Subtotals Options Sort-Do not sort
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select a column label which will used to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels which contains numbers that you want to subtotal.
        When In the 'Use function' box, select the function 'Sum'.
        When Shift to tab page 'Options'.
        Then The tab page 'Options' appears.
        When Uncheck the check box 'pre-sort area according to groups'.
        Then All items below label 'Sort' are disabled.
        When Click 'OK' button.
        Then The subtotal result is displayed correctly. And the data only be grouped, do not be sorted.
