# Cluster: 131
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 131

# Source: AOOTest-368_Data-Subtotals_Options_Include_format.html
    Scenario: AOOTest-368 Data-Subtotals Options Include format
        Given Open sample spreadsheet AOO_Calc_Subtotal_Formatted_YuZhen.ods
        When Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels). In this instance, click on column C
        When Click 'Data -> Subtotals'.
        When In the 'Group by' combo box select "Data"
        When In the 'Calculate subtotals for' box, select "Data"
        When In the 'Use function' box, select the function 'Count'.
        When Make sure the check box 'Include format' is unchecked in tab page 'Options'.
        When Click 'OK' button.
        When Press Ctrl_Z to Undo subtotal.
        When Repeat step 2-6.
        When Check the check box 'Include format' in tab page 'Options'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified. Please refer "Summary" above, item #3 for expected output. Essentially, the data will be sorted according to the 'Group by'option specified. The cell format will be moved with its original value.
