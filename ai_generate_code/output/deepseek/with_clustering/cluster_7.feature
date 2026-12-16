# Cluster: 7
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Data Subtotals Calculation and Sorting Options

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data for Subtotals is inserted as follows:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | OS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | MS    | 30   | 5   | A Ally    |
      | CS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |

  Scenario: Calculate subtotals with no column selected
    Given the cell range for subtotals is selected with the first row as column labels
    When the user clicks 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears with the '1st Group' tab page active
    And the 'Group by' combo box uses the first column label as its default value
    When the user ensures no checkboxes are checked in the 'Calculate subtotals for' box in any tab page
    And the user clicks 'OK'
    Then no subtotal results are displayed
    But the data is sorted according to the values in the column selected in the 'Group by' combo box
    When the user presses Ctrl_Z to undo
    Then the undo operation works successfully

  Scenario: Calculate subtotals with pre-sort disabled
    Given the cell range for subtotals is selected with the first row as column labels
    When the user clicks 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears with the '1st Group' tab page active
    When the user unchecks the 'Pre-sort area according to groups' checkbox on the 'Options' tab page
    And the user clicks 'OK'
    Then no subtotal results are displayed
    And the data is not sorted

  Scenario: Calculate subtotals with grouping and no sorting
    Given the cell range for subtotals is selected with the first row as column labels
    When the user clicks 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears with the '1st Group' tab page active
    When the user selects a column label in the 'Group by' combo box to group the data
    And the user selects a numeric column checkbox in the 'Calculate subtotals for' box
    And the user selects the 'Sum' function in the 'Use function' box
    And the user switches to the 'Options' tab page
    Then the 'Options' tab page appears
    When the user unchecks the 'Pre-sort area according to groups' checkbox
    Then all items below the 'Sort' label are disabled
    When the user clicks 'OK'
    Then the subtotal result is displayed correctly
    And the data is grouped but not sorted