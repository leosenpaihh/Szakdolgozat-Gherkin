# Cluster: 7
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
Feature: Calculate Subtotals for No Column Selected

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

  Scenario: Calculate subtotals with no column selected
    Given the cell range to calculate subtotals is selected
    When I click 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears
    And the 'Group by' combo box uses the first column label as its default value
    And no check box is checked in 'Calculate subtotals for'
    When I click 'OK' button
    Then there are no subtotal results
    And the data is sorted according to the values in the selected column label
    When I press Ctrl_Z
    Then the action works successfully
    When I repeat step 2 and 3
    And I uncheck 'Pre-sort area according to groups' on the 'Options' tab page
    When I click 'OK' button
    Then there are no subtotal results
    And the data is not sorted

# Source: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
Feature: Subtotals Options Sort

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for subtotals:
      | Level | Code | No | Team Name |
      | 20    | 4    |  B | Elle      |
      | 20    | 6    |  C | Sweet     |
      | 20    | 2    |  A | Chcomic   |
      | 30    | 5    |  A | Ally      |
      | 10    | 1    |  A | Joker     |
      | 10    | 3    |  B | Kevin     |

  Scenario: Do not sort subtotals
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data > Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a column label in the 'Group by' combo box
    And I select a check box in the 'Calculate subtotals for' box
    And I select the function 'Sum' in the 'Use function' box
    When I shift to tab page 'Options'
    Then the tab page 'Options' appears
    When I uncheck the check box 'pre-sort area according to groups'
    Then all items below label 'Sort' are disabled
    When I click the 'OK' button
    Then the subtotal result is displayed correctly
    And the data is grouped but not sorted

