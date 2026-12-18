# Csoport: 7
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Data Subtotals functionality

  Background:
    Given I launch the spreadsheet application
    And I create a new spreadsheet document
    And I insert the data for Subtotals

  Scenario Outline: Calculate subtotals with no column selected
    Given I select the cell range for subtotals
    When I click 'Data -> Subtotals'
    And I ensure no check box is checked in 'Calculate subtotals for'
    And I set 'Pre-sort area according to groups' to <pre_sort>
    And I click 'OK'
    Then I verify the subtotal results match <expected_result>
    And I press Ctrl+Z to undo

    Examples:
      | pre_sort | expected_result                                                                                             |
      | true     | no subtotal results and data is sorted according to the Group by column                                    |
      | false    | no subtotal results and data is not sorted                                                                  |

  Scenario: Calculate subtotals without sorting
    Given I select the cell range for subtotals
    When I click 'Data -> Subtotals'
    And I select a column label in 'Group by'
    And I select a check box in 'Calculate subtotals for'
    And I select the function 'Sum'
    And I shift to tab page 'Options'
    And I uncheck 'pre-sort area according to groups'
    And I click 'OK'
    Then the subtotal result is displayed correctly
    And the data is grouped but not sorted
