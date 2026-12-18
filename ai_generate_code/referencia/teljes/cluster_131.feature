# Cluster: 131
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 131

# Source: AOOTest-368_Data-Subtotals_Options_Include_format.html
    Scenario: AOOTest-368 Data-Subtotals Options Include format
        Given Open sample spreadsheet AOO_Calc_Subtotal_Formatted_YuZhen.ods
        Then File opens successfully in AOO
        When Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels). In this instance, click on column C
        Then Column C should now be highlighted
        When Click 'Data -> Subtotals'.
        Then The 'Subtotals' dialog appears. The current tab page is '1st Group'.
        When In the 'Group by' combo box select "Data"
        Then "Data" should now be highlighted.
        When In the 'Calculate subtotals for' box, select "Data"
        Then Should be able to select "Data"
        When In the 'Use function' box, select the function 'Count'.
        Then Should be able to highlight "Count"
        When Make sure the check box 'Include format' is unchecked in tab page 'Options'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified. Please refer "Summary" above, item #2 for expected output. Essentially, the data will be sorted according to the 'Group by'option specified.The cell format can't be moved with its original value, the new value moved into the cell inherit the format.
        When Press Ctrl_Z to Undo subtotal.
        Then Worksheet is returned to it's original state.
        When Repeat step 2-6.
        When Check the check box 'Include format' in tab page 'Options'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified. Please refer "Summary" above, item #3 for expected output. Essentially, the data will be sorted according to the 'Group by'option specified. The cell format will be moved with its original value.
