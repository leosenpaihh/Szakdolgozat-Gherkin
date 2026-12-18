# Cluster: 146
# AI: OPENAI
# Tesztesetek száma: 5

Feature: Data Subtotals Functionality

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data is inserted for subtotals with the following reference data:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario Outline: Refreshing subtotal results
    When the cell range to calculate subtotals is selected
    And "Data - Subtotals" is clicked
    Then the "Subtotal" dialog appears
    And the 'Group by' combo box uses the first column label as its default value
    And a column label is selected for grouping
    And a check box for the column labels to subtotal is selected
    And a function is selected
    And "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group

    Examples:
      | Action                              | Expected Result                                         |
      | Modify the source data              | The results will be refreshed automatically             |
      | Change values in source data cells   | The subtotal results will be recalculated and refreshed |
      | Delete rows of source data           | The results will be recalculated and refreshed correctly |
      | Undo and Redo                        | It works correctly                                     |

  Scenario: Displaying and manipulating subtotal results
    When the cell range to calculate subtotals is selected
    And "Data - Subtotals" is clicked
    Then the "Subtotals" dialog appears
    And the 'Group by' combo box uses the first column label as its default value
    And a check box for the column labels to subtotal is selected
    And the function 'Sum' is selected
    And "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the '-' button is clicked to fold the data range
    Then it works successfully
    When the '+' button is clicked to unfold the data range
    Then it works successfully
    When the '1' button on the top of the left side bar is clicked
    Then all layers will be folded, showing only the labels of the column and the Grand Total
    When the '3' button on the top of the left side bar is clicked
    Then all layers will be unfolded, showing all data and results
    When the '2' button on the top of the left side bar is clicked
    Then all data layers will be unfolded, showing only the labels of the column and the subtotal results

  Scenario: Checking subtotal labels
    When the cell range to calculate subtotals is selected
    And "Data - Subtotals" is clicked
    And a check box for the column labels which does not used for Group by is selected
    And the function 'Sum' is selected
    And "OK" button is clicked
    Then the subtotal result is displayed correctly
    And the labels for subtotal results are checked
    Then the labels' format for each group is {value} {Function}