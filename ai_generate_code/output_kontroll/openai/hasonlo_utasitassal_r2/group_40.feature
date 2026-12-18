# Csoport: 40
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html

Feature: Sort Criteria Functionality

  Background:
    Given the application is launched
    And a new spreadsheet document is created

  Scenario Outline: Sorting data with various criteria
    When input some data
    And click Data-)Sort in main menu
    Then the Sort dialog pops up
    When select an item in 'Sort by' list and choose '<SortOrder1>' then click OK
    Then verify data is sorted by the selected item <SortOrder1>
    When Undo * Redo for several times
    Then work correctly
    When save and close document
    When re-open document and select the data and click Data-)Sort again
    When in Sort dialog, change another item in '<ThenByList>' list and choose '<SortOrder2>' then click OK
    Then verify data is sorted first by the selected item ascending then sorted by selected item descending
    When click Data-)Sort
    Then verify data is sorted  first by the selected item ascending then sorted by selected item descending 
    When Undo * Redo
    Then work correctly
    When save and close document
    When reopen document
    Then verify data sort is not lost

  Examples:
    | SortOrder1 | ThenByList  | SortOrder2 |
    | Ascending  | Then by     | Descending  |
    | Ascending  | Sort by     | Descending  |
    | Ascending  | Then by     | Descending  |
    | Ascending  | Then by     | Descending  |
