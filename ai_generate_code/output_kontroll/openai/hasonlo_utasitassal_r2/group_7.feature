# Csoport: 7
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Subtotals Calculation in Spreadsheet

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And sample data is inserted for Subtotals

  Scenario Outline: Calculate subtotals with various options
    When selecting the cell range for subtotals
    And clicking 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears with the default values
    And making sure there is no checkbox checked in 'Calculate subtotals for'
    And clicking 'OK' button
    Then there are no subtotal results and data is sorted
    And pressing Ctrl+Z to undo it should work successfully
    And repeating the steps
    When unchecking 'Pre-sort area according to groups' on 'Options' tab
    And clicking 'OK' button
    Then there are no subtotal results and data is not sorted

  Examples:
    | Scenario                                         | Expected                                               |
    | AOOTest-354_Data-Subtotals_Calculate_subtotals | There are no subtotal results and data is sorted      |
    | AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort | The subtotal result is displayed correctly, data is not sorted |
