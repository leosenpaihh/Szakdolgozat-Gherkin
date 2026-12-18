# Cluster: 102
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-341_Sort_Options_Copy_sort_results_to.html
Feature: Sort Options and Verify Results

  Background:
    Given the application is launched
    And a new document is created

  Scenario: Verify sorting functionality and data persistence
    When I input some data
    Then the sort dialog pops up

    When I select an item in 'Sort by' list and choose 'Ascending'
    Then the data is sorted by the selected item ascending and case sensitively

    When I undo and redo for several times
    Then it works correctly

    When I move focus to another sheet and select a cell range
    Then a named range is created

    When I set focus to the original data
    Then nothing changes

    When I select an item in 'Sort by' list and choose 'Ascending'
    Then the data is sorted by the selected item ascending and case sensitively

    When I undo and redo for several times
    Then it works correctly

    When I save and close the document
    And I reopen the document
    Then the data sort is not lost

# Source: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
Feature: Sort Options with Multiple Sort Data Overlap

  Background:
    Given the application is launched and a document is created

  Scenario: Verifying sorting functionality with overlapping data
    When input some data into the document
    And set focus in this data range and click Data-)Sort
    Then the sort dialog pops up
    When select an item in 'Sort by' list then choose Ascending
    Then verify data is sorted according to the setting
    When undo and redo for several times
    Then it works correctly
    When input another data into the same sheet
    And set focus in data2 and click Data-)Sort
    Then the sort dialog pops up
    When select an item in 'Sort by' list then choose Ascending
    Then verify data is sorted according to the setting
    When save and close the document
    And reopen the document
    Then the sort is not lost

# Source: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html
Feature: Sort Options with Multiple Sorts and No Data Overlap

  Background:
    Given the application is launched
    And a document is created

  Scenario: Sort data without overlap
    When input data into the document
    And set focus on the data range
    And click "Data" then "Sort"
    Then the sort dialog pops up
    When select an item in the "Sort by" list and choose "Ascending"
    Then verify the data is sorted according to the setting
    When undo and redo several times
    Then it works correctly
    When input additional data into the same sheet
    And set focus on the new data and click "Data" then "Sort"
    Then the sort dialog pops up
    When select an item in the "Sort by" list and choose "Ascending"
    Then verify the data is sorted according to the setting
    When undo and redo several times
    Then it works correctly
    When open the sort dialog and check its settings
    Then verify the latter created sort parameter overwrites the prior sort parameter
    When save and close the document
    And reopen the document
    Then the sort result and parameters are not lost

