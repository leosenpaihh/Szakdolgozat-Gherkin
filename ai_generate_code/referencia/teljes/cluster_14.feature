# Cluster: 14
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 9

Feature: Cluster 14

# Source: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html
    Scenario: AOOTest-362 Data-Subtotals Function StDevPpopulation
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal.
        When In the 'Use function' box, select the function 'StDevP(population)'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Click the cell that contains the result of subtotal.
        Then There is a formula =SUBTOTAL(8,...) shown in formula bar.

# Source: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
    Scenario: AOOTest-367 Data-Subtotals No column selected for Group by
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select '-none-' on each tab page .
        When In the 'Calculate subtotals for' box, make sure there is no check box checked on '1st Group','2nd Group' and '3rd Group' tab pages.
        When Click 'OK' button.
        Then There is no subtotal result displayed.

# Source: AOOTest-363_Data-Subtotals_Function_Sum.html
    Scenario: AOOTest-363 Data-Subtotals Function Sum
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select a column label which will used to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels which contains numbers that you want to subtotal.
        When In the 'Use function' box, select the function 'Sum'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Click the cell that contains the result of subtotal.
        Then There is a formula =SUBTOTAL(9,...) shown in formula bar.

# Source: AOOTest-361_Data-Subtotals_Function_Product.html
    Scenario: AOOTest-361 Data-Subtotals Function Product
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal.
        When In the 'Use function' box, select the function 'Product'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Click the cell that contains the result of subtotal.
        Then There is a formula =SUBTOTAL(6,...) shown in formula bar.

# Source: AOOTest-360_Data-Subtotals_Function_Min.html
    Scenario: AOOTest-360 Data-Subtotals Function Min
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal.
        When In the 'Use function' box, select the function 'Min'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Click the cell that contains the result of subtotal.
        Then There is a formula =SUBTOTAL(5,...) shown in formula bar.

# Source: AOOTest-364_Data-Subtotals_Function_Varsample.html
    Scenario: AOOTest-364 Data-Subtotals Function Varsample
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal.
        When In the 'Use function' box, select the function 'Var(sample)'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Click the cell that contains the result of subtotal.
        Then There is a formula =SUBTOTAL(10,...) shown in formula bar.

# Source: AOOTest-359_Data-Subtotals_Function_Max.html
    Scenario: AOOTest-359 Data-Subtotals Function Max
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal.
        When In the 'Use function' box, select the function 'Max'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Click the cell that contains the result of subtotal.
        Then There is a formula =SUBTOTAL(4,...) shown in formula bar.

# Source: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
    Scenario: AOOTest-358 Data-Subtotals Function Countnumbers only
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select a column label which contains numbers or characters to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal.
        When In the 'Use function' box, select the function 'Count(numbers only)'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Click the cell that contains the result of subtotal.
        Then There is a formula =SUBTOTAL(2,...) shown in formula bar.

# Source: AOOTest-357_Data-Subtotals_Function_Average.html
    Scenario: AOOTest-357 Data-Subtotals Function Average
        Given Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
        When Click 'Data-) Subtotals'.
        Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value.
        When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data.
        When In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal.
        When In the 'Use function' box, select the function 'Average'.
        When Click 'OK' button.
        Then The subtotal result is displayed in hierarchy according to the 1st group option specified.
        When Click the cell that contains the result of subtotal.
        Then There is a formula =SUBTOTAL(1,...) shown in formula bar.
