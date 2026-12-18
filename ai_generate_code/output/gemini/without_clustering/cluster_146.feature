# Cluster: 146
# AI: GEMINI
# Tesztesetek száma: 5

# Source: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
Feature: Data Subtotals automatic refresh

  Scenario: Verify that subtotal results refresh automatically when source data is modified
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following subtotal data:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    When I select the cell range for subtotals
    And I click Data then Subtotals
    Then the Subtotal dialog appears with 1st Group tab selected
    And the Group by combo box defaults to the first column label
    When I select a column label in the Group by combo box
    And I select a check box in the Calculate subtotals for box
    And I select a function in the Use function box
    And I click the OK button
    Then the subtotal result is displayed in hierarchy
    When I modify the source data
    Then the subtotal results are refreshed automatically and are correct

# Source: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
Feature: Data Subtotals Recalculation

  Background:
    Given the application is launched
    And a new spreadsheet document is created

  Scenario: Recalculate subtotals when source data changes
    Given the following data is inserted into the spreadsheet:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    When the user selects the cell range containing the data
    And selects Data then Subtotals
    Then the Subtotal dialog appears with the first column label selected in the Group by combo box
    When the user selects a column label in the Group by combo box
    And selects a checkbox in the Calculate subtotals for box
    And selects a function in the Use function box
    And clicks the OK button
    Then the subtotal result is displayed in hierarchy
    When the user changes the values in some source data cells
    Then the subtotal results are recalculated and refreshed

# Source: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
Feature: Subtotals Recalculation after Row Deletion

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted into the spreadsheet:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | Elle      |
      | BS    | 20   | 6   | Sweet     |
      | BS    | 20   | 2   | Chcomic   |
      | CS    | 30   | 5   | Ally      |
      | MS    | 10   | 1   | Joker     |
      | MS    | 10   | 3   | Kevin     |

  Scenario: Recalculate and refresh subtotals when data rows are deleted
    Given the user selects the cell range containing the data
    When the user navigates to Data then Subtotals
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box defaults to the first column label
    When the user selects a column label in the Group by combo box
    And the user selects a check box in the Calculate subtotals for box
    And the user selects a function in the Use function box
    And the user clicks the OK button
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the user deletes rows of the source data
    Then the subtotal results are recalculated and refreshed automatically
    And the results are correct
    When the user performs an Undo and Redo operation
    Then the subtotals work correctly

# Source: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
Feature: Data Subtotals Layered Buttons

Background:
Given the application is launched
And a new spreadsheet document is created
And data is inserted for Subtotal calculation

Scenario: Verify layered buttons functionality on the left sidebar
Given the user selects the cell range to calculate subtotals
When the user clicks Data then Subtotals
Then the Subtotals dialog appears with 1st Group tab active
And the Group by combo box defaults to the first column label
When the user selects a column label in Group by
And the user selects column labels in Calculate subtotals for
And the user selects the Sum function in Use function
And the user clicks the OK button
Then the subtotal result is displayed in hierarchy
When the user clicks the - button
Then the data range is folded
When the user clicks the + button
Then the data range is unfolded
When the user clicks the 1 button on the left sidebar
Then all layers are folded showing only column labels and Grand Total
When the user clicks the 3 button on the left sidebar
Then all layers are unfolded showing all data and results
When the user clicks the 2 button on the left sidebar
Then all data layers are unfolded showing only column labels and subtotal results

# Source: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html
Feature: Data Subtotals Label

  Scenario: Subtotal label on one column not used for Group by
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | CS    | 10   | 3   | B Kevin   |
    When I select the cell range for subtotals
    And I click Data then Subtotals
    Then the Subtotal dialog appears with 1st Group tab
    And the Group by combo box defaults to the first column label
    When I select a column label in the Group by combo box
    And I select a check box in Calculate subtotals for that is not the Group by column
    And I select the Sum function in the Use function box
    And I click the OK button
    Then the subtotal result is displayed correctly
    And the labels for subtotal results are in the format {value} {Function}

