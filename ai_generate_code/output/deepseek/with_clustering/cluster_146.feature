# Cluster: 146
# AI: DEEPSEEK
# Tesztesetek száma: 5

Feature: Data Subtotals

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    And the cell range to calculate subtotals for is selected
    When "Data -> Subtotals" is clicked
    Then the "Subtotal" dialog appears
    And the current tab page is "1st Group"
    And the "Group by" combo box uses the first column label as its default value

  Scenario: Subtotals result can be refreshed automatically
    When a column label is selected in the "Group by" combo box
    And a numeric column label is checked in the "Calculate subtotals for" box
    And a function is selected in the "Use function" box
    And "OK" is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the source data is modified
    Then the subtotal results are refreshed automatically and are correct

  Scenario: Subtotals recalculates when source data changed
    When a column label is selected in the "Group by" combo box
    And a numeric column label is checked in the "Calculate subtotals for" box
    And a function is selected in the "Use function" box
    And "OK" is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the values in some source data cells are changed
    Then the subtotal results are recalculated and refreshed after that

  Scenario: Recalculate and refresh results when data rows deleted
    When a column label is selected in the "Group by" combo box
    And a numeric column label is checked in the "Calculate subtotals for" box
    And a function is selected in the "Use function" box
    And "OK" is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When rows of source data are deleted
    Then the subtotal results are recalculated and refreshed automatically and are correct
    When undo and redo is performed
    Then it works correctly

  Scenario: Layered buttons on left side bar for subtotal results
    When a column label is selected in the "Group by" combo box
    And a numeric column label is checked in the "Calculate subtotals for" box
    And the function "Sum" is selected in the "Use function" box
    And "OK" is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the "-" button is clicked to fold the data range
    Then it works successfully
    When the "+" button is clicked to unfold the data range
    Then it works successfully
    When the "1" button on the top of the left side bar is clicked
    Then all layers are folded and only the labels of column and the Grand Total are shown
    When the "3" button on the top of the left side bar is clicked
    Then all layers are unfolded and all data and results are shown
    When the "2" button on the top of the left side bar is clicked
    Then all data layers are unfolded and only the labels of column and the subtotal results are shown

  Scenario: Label-Subtotal on one column not the used for Group by
    When a column label is selected in the "Group by" combo box
    And a numeric column label that is not the "Group by" column is checked in the "Calculate subtotals for" box
    And the function "Sum" is selected in the "Use function" box
    And "OK" is clicked
    Then the subtotal result is displayed correctly
    And the label format for each group is "{value} {Function}"