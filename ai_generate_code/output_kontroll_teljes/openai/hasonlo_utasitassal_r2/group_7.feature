# Csoport: 7
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Subtotals Calculation

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert some data for Subtotals

  Scenario Outline: Calculate subtotals without sorting
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    And I make sure there is no check box checked in 'Calculate subtotals for'
    When I click 'OK' 
    Then there is no subtotal results
    And the data are sorted according to the values in the selected column
    When I press Ctrl_Z
    Then it works successfully
    When I uncheck the 'Pre-sort area according to groups' on 'Options' tab page
    When I click 'OK'
    Then there is no subtotal results
    And the data are not sorted

  Examples:
    | Level | Code | No | Team Name |
    | BS    | 20   | 4  | B Elle    |
    | BS    | 20   | 6  | C Sweet   |
    | BS    | 20   | 2  | A Chcomic |
    | MS    | 30   | 5  | A Ally    |
    | CS    | 10   | 1  | A Joker   |
    | CS    | 10   | 3  | B Kevin   |

  Scenario Outline: Calculate subtotals with grouping but without sorting
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    And I select a column label to group the data
    And I select a check box of the column labels containing numbers to subtotal
    And I select the function 'Sum'
    When I shift to the tab page 'Options'
    Then the tab page 'Options' appears
    And I uncheck the check box 'pre-sort area according to groups'
    And I click 'OK'
    Then the subtotal result is displayed correctly
    And the data is only grouped, not sorted

  Examples:
    | Level | Code | No | Team Name |
    | BS    | 20   | 4  | B Elle    |
    | BS    | 20   | 6  | C Sweet   |
    | BS    | 20   | 2  | A Chcomic |
    | CS    | 30   | 5  | A Ally    |
    | MS    | 10   | 1  | A Joker   |
    | CS    | 10   | 3  | B Kevin   |
