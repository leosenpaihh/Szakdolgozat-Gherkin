# Cluster: 102
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-341_Sort_Options_Copy_sort_results_to.html
Feature: Sort Options

  Scenario: Sort results in spreadsheet document
    Given I launch the application and create a spreadsheet document
    And I input some data
    When I select an item in the Sort by list and choose Ascending
    Then the Sort dialog pops up
    And the data is sorted by the selected item ascending and case sensitively
    When I perform Undo and Redo several times
    Then the operations work correctly
    When I move focus to another sheet and select a cell range
    Then a named range is created
    When I set focus to the original data
    And I select an item in the Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending and case sensitively
    When I perform Undo and Redo several times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the data sort is not lost

# Source: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
Feature: Sort Options Multiple Sort Data Overlap

  Scenario: Verify sorting behavior with multiple data ranges in a document
    Given I launch the application and create a spreadsheet document
    And I input data into the document
    When I set focus in the data range and click Data then Sort
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending
    Then the data is sorted according to the setting
    When I perform Undo and Redo for several times
    Then the operations work correctly
    When I input another data into the same sheet
    And I set focus in the new data and click Data then Sort
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending
    Then the data is sorted according to the setting
    When I save and close the document
    And I reopen the document
    Then the sort settings are not lost

# Source: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html
Feature: Sort Options - Multiple sort no data overlap

  Scenario: Verify multiple sort operations without data overlap
    Given I launch the application and create a spreadsheet document
    And I input data into the document
    When I set focus in the data range and click Data then Sort
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending
    Then the data is sorted according to the setting
    When I perform Undo and Redo several times
    Then the operations work correctly
    When I input another set of data into the same sheet
    And I set focus in the second data range and click Data then Sort
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending
    Then the data is sorted according to the setting
    When I perform Undo and Redo several times
    Then the operations work correctly
    When I open the Sort dialog and check its setting
    Then the latter created sort parameter overwrites the prior sort parameter
    When I save and close the document
    And I reopen the document
    Then the sort result and parameter are not lost

