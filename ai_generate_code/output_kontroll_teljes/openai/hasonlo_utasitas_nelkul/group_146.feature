# Csoport: 146
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html

Feature: Data Subtotals Functionality

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And some data for Subtotals is inserted

  Scenario: Result can be refreshed automatically
    Given the following data is used for reference:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    When the cell range for subtotals is selected
    And "Data - Subtotals" is clicked
    Then the 'Subtotal' dialog appears
    And the combo box 'Group by' uses the first column label as its default value
    When a column label is selected in 'Group by' combo box
    And check boxes are selected in 'Calculate subtotals for' box
    And a function is selected in 'Use function' box
    And "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the source data is modified
    Then the results of subtotals are refreshed automatically and they are correct

  Scenario: Recalculates subtotals when source data changed
    Given the following data is used for reference:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    When the cell range for subtotals is selected
    And "Data - Subtotals" is clicked
    Then the 'Subtotal' dialog appears
    And the combo box 'Group by' uses the first column label as its default value
    When a column label is selected in 'Group by' combo box
    And check boxes are selected in 'Calculate subtotals for' box
    And a function is selected in 'Use function' box
    And "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the values in some source data cells are changed
    Then the subtotal results are recalculated and refreshed

  Scenario: Recalculate and refresh results when data rows deleted
    Given the following data is used for reference:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    When the cell range for subtotals is selected
    And "Data - Subtotals" is clicked
    Then the 'Subtotal' dialog appears
    And the combo box 'Group by' uses the first column label as its default value
    When a column label is selected in 'Group by' combo box
    And check boxes are selected in 'Calculate subtotals for' box
    And a function is selected in 'Use function' box
    And "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When rows of source data are deleted
    Then the results of subtotals are recalculated and refreshed automatically and they are correct
    When the action is undone and redone
    Then it works correctly

  Scenario: Layered buttons on left side bar for subtotal results
    Given the following data is used for reference:
      | Level | Code | No | Team Name |
      
    When the cell range for subtotals is selected
    And "Data - Subtotals" is clicked
    Then the 'Subtotals' dialog appears
    And the combo box 'Group by' uses the first column label as its default value
    When a function 'Sum' is selected in 'Use function' box
    And "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the '-' button is clicked to fold the data range
    Then it works successfully
    When the '+' button is clicked to unfold the data range
    Then it works successfully
    When the '1' button on the top of the left side bar is clicked
    Then all layers are folded showing only the labels of column and the Grand Total
    When the '3' button on the top of the left side bar is clicked
    Then all layers are unfolded showing all data and results
    When the '2' button on the top of the left side bar is clicked
    Then all data layers are unfolded showing only the labels of column and the subtotal results

  Scenario: Label subtotal on one column not the one used for Group by
    Given the following data is used for reference:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | CS    | 10   | 3  | B Kevin   |
    When the cell range for subtotals is selected
    And "Data - Subtotals" is clicked
    Then the 'Subtotal' dialog appears
    And the combo box 'Group by' uses the first column label as its default value
    When a check box is selected in 'Calculate subtotals for' box but not the column 'Group by'
    And a function 'Sum' is selected in 'Use function' box
    And "OK" button is clicked
    Then the subtotal result is displayed correctly
    When the labels for subtotal results are checked
    Then the labels' format for each group is "{value} {Function}"
