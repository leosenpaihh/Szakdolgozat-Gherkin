# Csoport: 102
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html

Feature: Sort Options Functionality

  Background:
    Given the application is launched
    And a sc document is created

  Scenario: Copy sort results
    When I input some data
    Then the sort dialog pops up
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then data is sorted by the selected item ascending and case sensitively
    When I perform undo and redo several times
    Then it works correctly
    When I move focus to another sheet then select a cell range
    Then a named range is created
    When I set focus to the original data
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then data is sorted by the selected item ascending and case sensitively
    When I perform undo and redo several times
    Then it works correctly
    When I save and close the document
    When I reopen the document
    Then data sort is not lost

  Scenario: Multiple sort data overlap
    When I input some data into the document
    When I set focus in this data range and click Data -> Sort
    Then the sort dialog pops up
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then data is sorted according to the setting
    When I perform undo and redo several times
    Then it works correctly
    When I input another data into the same sheet
    When I set focus in data2 and click Data -> Sort
    Then the sort dialog pops up
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then data is sorted according to the setting
    When I save and close the document
    When I reopen the document
    Then sort is not lost

  Scenario: Multiple sort no data overlap
    When I input some data into the document
    When I set focus in this data range and click Data -> Sort
    Then the sort dialog pops up
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then data is sorted according to the setting
    When I perform undo and redo several times
    Then it works correctly
    When I input another data into the same sheet
    When I set focus in data2 and click Data -> Sort
    Then the sort dialog pops up
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then data is sorted according to the setting
    When I perform undo and redo several times
    Then it works correctly
    When I open the sort dialog and check its setting
    Then the latter created sort parameter overwrites the prior sort parameter
    When I save and close the document
    When I reopen the document
    Then sort result and parameter are not lost
