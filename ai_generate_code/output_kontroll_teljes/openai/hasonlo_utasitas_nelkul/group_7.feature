# Csoport: 7
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Data Subtotals Functionality

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert data for subtotals

  Scenario: Calculate subtotals for No column selected
    Given the following data is inserted:
      | Level | Code | No | Team Name  |
      | BS    | 20   | 4  | B Elle     |
      | OS    | 20   | 6  | C Sweet    |
      | BS    | 20   | 2  | A Chcomic  |
      | MS    | 30   | 5  | A Ally     |
      | CS    | 10   | 1  | A Joker    |
      | MS    | 10   | 3  | B Kevin    |
    When I select the cell range to calculate subtotals for
    And I click 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears
    And the combo box 'Group by' uses the first column label as its default value
    And no check box is checked in 'Calculate subtotals for'
    When I click 'OK' button
    Then there are no subtotal results
    And the data are sorted according to the values in the selected column
    When I press Ctrl_Z to undo
    Then it works successfully
    When I repeat the previous steps
    And I uncheck the 'Pre-sort area according to groups' on 'Options' tab page
    When I click 'OK' button
    Then there are no subtotal results
    And the data are not sorted

  Scenario: Options to not sort when calculating subtotals
    Given the following data is inserted:
      | Level | Code | No | Team Name  |
      | BS    | 20   | 4  | B Elle     |
      | BS    | 20   | 6  | C Sweet    |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally     |
      | MS    | 10   | 1  | A Joker    |
      | CS    | 10   | 3  | B Kevin    |
    When I select the cell range to calculate subtotals for
    And I click 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears
    And the combo box 'Group by' uses the first column label as its default value
    When I select a column label in the 'Group by' combo box
    And I select a check box in 'Calculate subtotals for'
    And I select the function 'Sum' in the 'Use function' box
    And I switch to the 'Options' tab page
    Then the tab page 'Options' appears
    When I uncheck 'pre-sort area according to groups'
    Then all items below label 'Sort' are disabled
    When I click 'OK' button
    Then the subtotal result is displayed correctly
    And the data is grouped and not sorted
