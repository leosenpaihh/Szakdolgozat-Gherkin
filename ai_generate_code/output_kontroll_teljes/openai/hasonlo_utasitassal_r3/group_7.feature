# Csoport: 7
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Subtotal Calculation in Spreadsheet

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert some data for subtotals

  Scenario Outline: Calculate subtotals for No column selected
    When I select the cell range to calculate subtotals
    And I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears with '1st Group' selected
    And no check box is checked in 'Calculate subtotals for'
    When I click 'OK'
    Then there are no subtotal results
    And the data are sorted according to the values in the column of the selected label
    When I press Ctrl_Z to Undo it
    Then it works successfully
    When I repeat the previous steps
    And I uncheck 'Pre-sort area according to groups' on 'Options' tab page
    When I click 'OK'
    Then there are no subtotal results
    And the data are not sorted

  Examples:
    | Level | Code | No | Team Name |
    | BS    | 20   | 4  | B Elle    |
    | BS    | 20   | 6  | C Sweet   |
    | BS    | 20   | 2  | A Chcomic |
    | MS    | 30   | 5  | A Ally    |
    | CS    | 10   | 1  | A Joker   |
    | CS    | 10   | 3  | B Kevin   |

  Scenario Outline: Options - Do not sort
    When I select the cell range to calculate subtotals
    And I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears with '1st Group' selected
    When I select "<GroupBy>" in the 'Group by' combo box
    And I check "<SubtotalColumn>" in 'Calculate subtotals for'
    And I select 'Sum' in 'Use function'
    And I shift to tab page 'Options'
    And I uncheck 'pre-sort area according to groups'
    When I click 'OK'
    Then the subtotal result is displayed correctly
    And the data is grouped but not sorted

  Examples:
    | GroupBy | SubtotalColumn |
    | Team Name | No          |
