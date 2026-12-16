# Cluster: 7
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
Feature: Calculate subtotals for No column selected

  Scenario: Calculate subtotals with no column selected in Calculate subtotals for
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data for Subtotals
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | OS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | MS    | 30   | 5   | A Ally    |
      | CS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I make sure there is no check box checked in box 'Calculate subtotals for' in any tab page
    And I click 'OK' button
    Then there is no subtotal results
    But the data are sorted according to the values in the column of which label is selected in combo box Group by
    When I press Ctrl_Z to Undo it
    Then it works successfully
    When I repeat selecting the cell range and clicking 'Data - Subtotals'
    And I uncheck the 'Pre-sort area according to groups' on 'Options' tab page
    And I click 'OK' button
    Then there is no subtotal results
    And the data are not sorted

# Source: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
Feature: Data Subtotals Options Sort Do not sort

Scenario: Create subtotals without pre-sorting the area
  Given I launch the application
  And I create a new spreadsheet document
  And I insert the following data for Subtotals:
    | Level | Code | No. | Team Name |
    | BS    | 20   | 4   | B Elle    |
    | BS    | 20   | 6   | C Sweet   |
    | BS    | 20   | 2   | A Chcomic |
    | CS    | 30   | 5   | A Ally    |
    | MS    | 10   | 1   | A Joker   |
    | CS    | 10   | 3   | B Kevin   |
  When I select the cell range that I want to calculate subtotals for
  And I click 'Data - Subtotals'
  Then the 'Subtotal' dialog appears
  And the current tab page is '1st Group'
  And the combo box 'Group by' uses the first column label as its default value
  When I select a column label in the 'Group by' combo box which will be used to group the data
  And I select a check box in the 'Calculate subtotals for' box of the column labels which contains numbers that I want to subtotal
  And I select the function 'Sum' in the 'Use function' box
  And I shift to tab page 'Options'
  Then the tab page 'Options' appears
  When I uncheck the check box 'pre-sort area according to groups'
  Then all items below label 'Sort' are disabled
  When I click 'OK' button
  Then the subtotal result is displayed correctly
  And the data is only grouped and is not sorted

