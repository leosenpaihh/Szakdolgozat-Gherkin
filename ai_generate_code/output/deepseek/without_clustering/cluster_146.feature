# Cluster: 146
# AI: DEEPSEEK
# Tesztesetek száma: 5

# Source: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
Feature: Subtotals result can be refreshed automatically

  Scenario: Refresh subtotals automatically after modifying source data
    Given the application is launched
    When I create a new spreadsheet document
    And I insert the following data for Subtotals:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    And I select the cell range that I want to calculate subtotals for
    And I click 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the 'Group by' combo box uses the first column label as its default value
    When I select a column label in the 'Group by' combo box to group the data
    And I select a check box of the column labels containing numbers in the 'Calculate subtotals for' box
    And I select a function in the 'Use function' box
    And I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I modify the source data
    Then the subtotal results are refreshed automatically
    And the subtotal results are correct

# Source: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
Feature: Recalculate subtotals when source data changed

  Scenario: Recalculate subtotals when source data changed
    Given the application is launched
    When a new spreadsheet document is created
    And data is inserted for Subtotals as follows:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    And the cell range to calculate subtotals for is selected, with contents in the first row regarded as column labels
    And 'Data-> Subtotals' is clicked
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the 'Group by' combo box uses the first column label as its default value
    When a column label is selected in the 'Group by' combo box to group the data
    And a check box of column labels containing numbers to subtotal is selected in the 'Calculate subtotals for' box
    And a function is selected in the 'Use function' box
    And the 'OK' button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When values in some source data cells are changed
    Then the subtotal results are recalculated and refreshed after that

# Source: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
Feature: Subtotals recalculate and refresh results when data rows are deleted

  Scenario: Recalculate and refresh subtotals after deleting source data rows
    Given the application is launched
    When a new spreadsheet document is created
    And data is inserted for Subtotals with columns Level, Code, No., Team Name and rows: BS 20 4 B Elle, BS 20 6 C Sweet, BS 20 2 A Chcomic, CS 30 5 A Ally, MS 10 1 A Joker, MS 10 3 B Kevin
    And the cell range to calculate subtotals for is selected with the first row regarded as column labels
    And Data - Subtotals is clicked
    Then the Subtotal dialog appears with the current tab page as 1st Group and the Group by combo box using the first column label as its default value
    When a column label is selected in the Group by combo box to group the data
    And a check box of the column labels containing numbers to subtotal is selected in the Calculate subtotals for box
    And a function is selected in the Use function box
    And the OK button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When rows of source data are deleted
    Then the results of subtotals are recalculated and refreshed automatically and are correct
    When Undo and Redo is performed
    Then it works correctly

# Source: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
Feature: Data Subtotals Layered Buttons on Left Side Bar for Subtotal Results

Scenario: AOOTest-366 Verify layered buttons on left side bar for subtotal results
  Given the application is launched
  When a new spreadsheet document is created
  And data is inserted for Subtotals
  And the cell range that you want to calculate subtotals for is selected
  And the first row contents are regarded as column labels
  When Data - Subtotals is clicked
  Then the Subtotals dialog appears
  And the current tab page is 1st Group
  And the Group by combo box uses the first column label as its default value
  When a column label which will be used to group the data is selected in the Group by combo box
  And a check box of the column labels containing numbers to subtotal is selected in the Calculate subtotals for box
  And the function Sum is selected in the Use function box
  And the OK button is clicked
  Then the subtotal result is displayed in hierarchy according to the 1st group option specified
  When the minus button is clicked to fold the data range
  Then it works successfully
  When the plus button is clicked to unfold the data range
  Then it works successfully
  When the 1 button on the top of the left side bar is clicked
  Then all layers are folded
  And only the labels of column and the Grand Total are shown
  When the 3 button on the top of the left side bar is clicked
  Then all layers are unfolded
  And all data and results are shown
  When the 2 button on the top of the left side bar is clicked
  Then all data layers are unfolded
  And only the labels of column and the subtotal results are shown

# Source: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html
Feature: Data Subtotals Label Subtotal on one column not used for Group by

  Scenario: Calculate subtotals with label format on one column not used for Group by
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for Subtotals
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | CS    | 10   | 3   | B Kevin   |
    When the cell range that you want to calculate subtotals for is selected
    And Data - Subtotals is clicked
    Then the Subtotal dialog appears
    And the current tab page is 1st Group
    And the Group by combo box uses the first column label as its default value
    When a column label which will be used to group the data is selected in the Group by combo box
    And one check box of the column labels which contains numbers that you want to subtotal but not the column Group by is selected in the Calculate subtotals for box
    And the function Sum is selected in the Use function box
    And the OK button is clicked
    Then the subtotal result is displayed correctly
    And the labels format for each group is {value} {Function}

