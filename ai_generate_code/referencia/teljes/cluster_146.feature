# Cluster: 146
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 5

Feature: Cluster 146

# Source: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
    Scenario: AOOTest-373 Data-Subtotals Result can be refreshed automatically
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select a column label which will used to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels which contains numbers that you want to subtotal.
        When In the 'Use function' box, select a function .
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Modify the source data, and check the results of subtotals.
        Then The results will be refreshed automatically. They are correct.

# Source: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
    Scenario: AOOTest-371 Data-Subtotals Recalculates subtotals when source data changed
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select a column label which will used to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels which contains numbers that you want to subtotal.
        When In the 'Use function' box, select a function.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Change the values in some source data cells.
        Then The subtotal results will be recalculated and refreshed after that.

# Source: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
    Scenario: AOOTest-377 AOO4.0Data-Subtotals Recalculate and refresh results when data rows deleted
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data -) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select a column label which will used to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels which contains numbers that you want to subtotal.
        When In the 'Use function' box, select a function .
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Delete rows of source data, and check the results of subtotals.
        Then The results will be recalculated and refreshed automatically. They are correct.
        When Undo and Redo it.
        Then It works correctly.

# Source: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
    Scenario: AOOTest-366 Data-Subtotals Layered buttons on left side bar for subtotal results
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotals' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select a column label which will used to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels which contains numbers that you want to subtotal.
        When In the 'Use function' box, select the function 'Sum'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Click the '-' button to fold the data range.
        Then It works successfully.
        When Click the '+' button to unfold the data range.
        Then It works successfully.
        When Click the '1' button on the top of the left side bar.
        Then All layers will be folded. Only the labels of column and the Grand Total are shown.
        When Click the '3' button on the top of the left side bar.
        Then All layers will be unfolded. All data and results are shown.
        When Click the '2' button on the top of the left side bar.
        Then All data layers will be unfolded. Only the labels of column and the subtotal results are shown.

# Source: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html
    Scenario: AOOTest-365 Data-Subtotals Label-Subtotal on one column not the used for Group by
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select a column label which will used to group the data.
        When In the 'Calculate subtotals for' box, select one check box of the column labels which contains numbers that you want to subtotal but not the column 'Group by'.
        When In the 'Use function' box, select the function 'Sum'.
        When Click 'OK' button.
        Then The subtotal result is displayed correctly.
        When Check the labels for subtotal results.
        Then The labels' format for each group is {value} {Function} .
