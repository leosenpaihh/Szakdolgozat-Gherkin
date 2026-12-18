# Cluster: 146
# AI: OPENAI
# Tesztesetek száma: 5

# Source: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
Feature: Automatic Refresh of Subtotals in Spreadsheet

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data is inserted for subtotals with the following values:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario: Refreshing Subtotals Automatically
    Given the cell range for subtotals is selected
    When the "Data" menu is accessed and "Subtotals" is clicked
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the 'Group by' combo box has the first column label selected
    When a column label is selected in the 'Group by' combo box
    And a check box is selected in the 'Calculate subtotals for' box
    And a function is selected in the 'Use function' box
    When the "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the source data is modified
    Then the results of subtotals are refreshed automatically
    And the results are correct

# Source: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
Feature: Recalculate Subtotals when Source Data Changed

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for Subtotals:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario: Recalculate subtotals when source data cells are changed
    Given the cell range to calculate subtotals is selected
    When "Data -> Subtotals" is clicked
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When a column label is selected in the 'Group by' combo box
    And check boxes are selected in the 'Calculate subtotals for' box
    And a function is selected in the 'Use function' box
    When the 'OK' button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When values in some source data cells are changed
    Then the subtotal results are recalculated and refreshed

# Source: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
Feature: Subtotals Recalculation and Refresh

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data is inserted for subtotals with the following values:
      | Level | Code | No | Team Name |
      | 20    | 4    | B  | Elle      |
      | 20    | 6    | C  | Sweet     |
      | 20    | 2    | A  | Chcomic   |
      | 30    | 5    | A  | Ally      |
      | 10    | 1    | A  | Joker     |
      | 10    | 3    | B  | Kevin     |

  Scenario: Recalculate and refresh results when data rows are deleted
    Given I select the cell range that I want to calculate subtotals for
    When I click on 'Data' and select 'Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a column label in the 'Group by' combo box
    And I select check boxes for the column labels in the 'Calculate subtotals for' box
    And I select a function in the 'Use function' box
    When I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I delete rows of source data
    Then the results of subtotals are recalculated and refreshed automatically
    And they are correct
    When I undo the last action
    Then it works correctly
    When I redo the last action
    Then it works correctly

# Source: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
Feature: Subtotals Calculation in Spreadsheet Application

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data for subtotals is inserted

  Scenario: Calculate subtotals and manage data layers
    Given the cell range to calculate subtotals is selected
    When I click 'Data' and select 'Subtotals'
    Then the 'Subtotals' dialog appears
    And the 'Group by' combo box uses the first column label as its default value
    When I select a column label to group the data
    And I select checkboxes for the column labels to calculate subtotals
    And I select 'Sum' in the 'Use function' box
    And I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the specified group
    When I click the '-' button to fold the data range
    Then it works successfully
    When I click the '+' button to unfold the data range
    Then it works successfully
    When I click the '1' button on the top of the left side bar
    Then all layers will be folded, showing only the labels of column and the Grand Total
    When I click the '3' button on the top of the left side bar
    Then all layers will be unfolded, showing all data and results
    When I click the '2' button on the top of the left side bar
    Then all data layers will be unfolded, showing only the labels of column and the subtotal results

# Source: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html
Feature: Subtotals Calculation in Spreadsheet

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for Subtotals:
      | Level | Code | No | Team Name |
      | 20    | 4    | B  | Elle      |
      | 20    | 6    | C  | Sweet     |
      | 20    | 2    | A  | Chcomic   |
      | 30    | 5    | A  | Ally      |
      | 10    | 1    | A  | Joker     |
      | 10    | 3    | B  | Kevin     |

  Scenario: Calculate Subtotals for a Specified Column
    Given the cell range for subtotals is selected
    When "Data" -> "Subtotals" is clicked
    Then the "Subtotal" dialog appears
    And the "Group by" combo box uses the first column label as its default value
    When the "Group by" combo box selects a column label to group the data
    And the "Calculate subtotals for" box selects one check box of the column labels
    And the "Use function" box selects the function "Sum"
    When the "OK" button is clicked
    Then the subtotal result is displayed correctly
    And the labels for subtotal results are checked
    Then the labels' format for each group is {value} {Function}

