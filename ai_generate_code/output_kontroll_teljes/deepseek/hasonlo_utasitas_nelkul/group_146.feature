# Csoport: 146
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html

Feature: Data Subtotals

  Background:
    Given Launch application
    And Create a new spreadsheet document
    And Insert some data for Subtotals
    And The following data is used as a reference:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario: AOOTest-373 Data Subtotals result can be refreshed automatically
    Given Select the cell range that you want to calculate subtotals for
    And The contents in the first row will be regarded as column labels
    When Click 'Data -> Subtotals'
    Then The 'Subtotal' dialog appears
    And The current tab page is '1st Group'
    And The combo box 'Group by' uses the first column label as its default value
    When In the 'Group by' combo box select a column label which will be used to group the data
    And In the 'Calculate subtotals for' box select a check box of the column labels which contains numbers that you want to subtotal
    And In the 'Use function' box select a function
    And Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Modify the source data
    Then The results will be refreshed automatically
    And They are correct

  Scenario: AOOTest-371 Data Subtotals recalculates subtotals when source data changed
    Given Select the cell range that you want to calculate subtotals for
    And The contents in the first row will be regarded as column labels
    When Click 'Data -> Subtotals'
    Then The 'Subtotal' dialog appears
    And The current tab page is '1st Group'
    And The combo box 'Group by' uses the first column label as its default value
    When In the 'Group by' combo box select a column label which will be used to group the data
    And In the 'Calculate subtotals for' box select a check box of the column labels which contains numbers that you want to subtotal
    And In the 'Use function' box select a function
    And Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Change the values in some source data cells
    Then The subtotal results will be recalculated and refreshed after that

  Scenario: AOOTest-377 AOO4.0 Data Subtotals recalculate and refresh results when data rows deleted
    Given Select the cell range that you want to calculate subtotals for
    And The contents in the first row will be regarded as column labels
    When Click 'Data -> Subtotals'
    Then The 'Subtotal' dialog appears
    And The current tab page is '1st Group'
    And The combo box 'Group by' uses the first column label as its default value
    When In the 'Group by' combo box select a column label which will be used to group the data
    And In the 'Calculate subtotals for' box select a check box of the column labels which contains numbers that you want to subtotal
    And In the 'Use function' box select a function
    And Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Delete rows of source data
    Then The results will be recalculated and refreshed automatically
    And They are correct
    When Undo and Redo it
    Then It works correctly

  Scenario: AOOTest-366 Data Subtotals layered buttons on left side bar for subtotal results
    Given Select the cell range that you want to calculate subtotals for
    And The contents in the first row will be regarded as column labels
    When Click 'Data -> Subtotals'
    Then The 'Subtotals' dialog appears
    And The current tab page is '1st Group'
    And The combo box 'Group by' uses the first column label as its default value
    When In the 'Group by' combo box select a column label which will be used to group the data
    And In the 'Calculate subtotals for' box select a check box of the column labels which contains numbers that you want to subtotal
    And In the 'Use function' box select the function 'Sum'
    And Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Click the '-' button to fold the data range
    Then It works successfully
    When Click the '+' button to unfold the data range
    Then It works successfully
    When Click the '1' button on the top of the left side bar
    Then All layers will be folded
    And Only the labels of column and the Grand Total are shown
    When Click the '3' button on the top of the left side bar
    Then All layers will be unfolded
    And All data and results are shown
    When Click the '2' button on the top of the left side bar
    Then All data layers will be unfolded
    And Only the labels of column and the subtotal results are shown

  Scenario: AOOTest-365 Data Subtotals label subtotal on one column not used for Group by
    Given Select the cell range that you want to calculate subtotals for
    And The contents in the first row will be regarded as column labels
    When Click 'Data -> Subtotals'
    Then The 'Subtotal' dialog appears
    And The current tab page is '1st Group'
    And The combo box 'Group by' uses the first column label as its default value
    When In the 'Group by' combo box select a column label which will be used to group the data
    And In the 'Calculate subtotals for' box select one check box of the column labels which contains numbers that you want to subtotal but not the column 'Group by'
    And In the 'Use function' box select the function 'Sum'
    And Click 'OK' button
    Then The subtotal result is displayed correctly
    When Check the labels for subtotal results
    Then The labels' format for each group is {value} {Function}
