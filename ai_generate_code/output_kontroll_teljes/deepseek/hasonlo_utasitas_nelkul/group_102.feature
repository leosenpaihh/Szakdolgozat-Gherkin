# Csoport: 102
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html

Feature: Sort Options

Scenario: Sort results and copy sort results to HTML
  Given Launch application then create a sc document
  When Input some data
  Then Sort dialog pops up
  When Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending and case sensitively
  When Undo and Redo for several times
  Then Work correctly
  When Move focus to another sheet then select a cell range
  Then A named range is created
  When Set focus to the original data
  And Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending and case sensitively
  When Undo and Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Verify data sort is not lost

Scenario: Multiple sort data overlap
  Given Launch application then create a sc document
  When Input some data into document
  And Set focus in this data range and click Data->Sort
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

Scenario: Multiple sort no data overlap
  Given Launch application then create a sc document
  When Input some data into document
  And Set focus in this data range and click Data->Sort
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
  When Undo and Redo for several times
  Then Work correctly
  When Open Sort dialog and check its setting
  Then Verify the latter created sort parameter is overwrite the prior sort parameter
  When Save and close document
  And Reopen document
  Then Sort result and parameter are not lost
