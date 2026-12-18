# Csoport: 102
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html

Feature: Sort Options Functionality

Background:
Given the application is launched and a document is created

Scenario: AOOTest-341 Sort Options Copy sort results to
Given I input some data
When I open the Sort dialog
And I select an item in the Sort by list and choose Ascending
Then the data is sorted by the selected item ascending and case sensitively
And undo and redo work correctly
When I move focus to another sheet and select a cell range
Then a named range is created
When I set focus to the original data
And I select an item in the Sort by list and choose Ascending
Then the data is sorted by the selected item ascending and case sensitively
And undo and redo work correctly
When I save and close the document
And I reopen the document
Then the data sort is not lost

Scenario: AOOTest-347 Sort Options Multiple sort data overlap
Given I input data into the document
When I set focus in the data range and click Data then Sort
Then the Sort dialog pops up
When I select an item in the Sort by list then choose Ascending
Then the data is sorted according to the setting
And undo and redo work correctly
When I input another data into the same sheet
And I set focus in the second data range and click Data then Sort
Then the Sort dialog pops up
When I select an item in the Sort by list then choose Ascending
Then the data is sorted according to the setting
When I save and close the document
And I reopen the document
Then the sort is not lost

Scenario: AOOTest-348 Sort Options Multiple sort no data overlap
Given I input data into the document
When I set focus in the data range and click Data then Sort
Then the Sort dialog pops up
When I select an item in the Sort by list then choose Ascending
Then the data is sorted according to the setting
And undo and redo work correctly
When I input another data into the same sheet
And I set focus in the second data range and click Data then Sort
Then the Sort dialog pops up
When I select an item in the Sort by list then choose Ascending
Then the data is sorted according to the setting
And undo and redo work correctly
When I open Sort dialog
Then the latter created sort parameter overwrites the prior sort parameter
When I save and close the document
And I reopen the document
Then the sort result and parameter are not lost
