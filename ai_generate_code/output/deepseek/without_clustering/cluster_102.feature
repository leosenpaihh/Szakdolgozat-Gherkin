# Cluster: 102
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-341_Sort_Options_Copy_sort_results_to.html
Feature: Sort Options Copy Sort Results to HTML

Scenario: Verify sort results are preserved after saving, closing, and reopening the document
Given I launch the application and create a sc document
When I input some data
Then the Sort dialog pops up
When I select an item in the Sort by list and choose Ascending
Then the data is sorted by the selected item ascending and case sensitively
When I undo and redo several times
Then the operations work correctly
When I move focus to another sheet and select a cell range
Then a named range is created
When I set focus to the original data
And I select an item in the Sort by list and choose Ascending
Then the data is sorted by the selected item ascending and case sensitively
When I undo and redo several times
Then the operations work correctly
When I save and close the document
And I reopen the document
Then the data sort is not lost

# Source: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
Feature: Sort Options Multiple sort data overlap

  Scenario: Sort data and verify persistence after save and reopen
    Given Launch application then create a sc document
    And Input some data into document
    When Set focus in this data range and click Data->Sort
    Then Sort dialog pops up
    When Select an item in 'Sort by' list then choose Ascending
    Then Verify data is sorted according to the setting
    When Undo and Redo for several times
    Then Work correctly
    When Input another data into same sheet
    And Set focus in data2 and click Data->Sort
    Then Sort dialog pops up
    When Select an item in 'Sort by' list then choose Ascending
    Then Verify data is sorted according to the setting
    When Save and close document
    And Reopen document
    Then Sort is not lost

# Source: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html
Feature: Sort Options Multiple sort no data overlap

Scenario: Verify multiple sort operations preserve correct sort parameters without data overlap
  Given Launch application then create a sc document
  And Input some data into document
  When Set focus in this data range and click Data->Sort
  Then Sort dialog pops up
  When Select an item in 'Sort by' list then choose Ascending
  Then Verify data is sorted according to the setting
  When Undo * Redo for several times
  Then Work correctly
  When Input another data into same sheet
  And Set focus in data2 and click Data->Sort
  Then Sort dialog pops up
  When Select an item in 'Sort by' list then choose Ascending
  Then Verify data is sorted according to the setting
  When Undo * Redo for several times
  Then Work correctly
  When Open Sort dialog and check its setting
  Then Verify the latter created sort parameter is overwrite the prior sort parameter
  When Save * close document
  And Reopen document
  Then Sort result and parameter are not lost

