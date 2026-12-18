# Cluster: 102
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 102

# Source: AOOTest-341_Sort_Options_Copy_sort_results_to.html
    Scenario: AOOTest-341 Sort Options Copy sort results to
        Given Launch application then create a sc document.
        When Input some data.
        Then Sort dialog pops up.
        When Select an item in 'Sort by' list and choose 'Ascending'.
        Then Verify data is sorted by the selected item ascending and case sensitively.
        When Undo * Redo for several times.
        Then Work correctly.
        When Move focus to another sheet then select a cell range.
        Then A named range is created.
        When Set focus to the original data.
        When Select an item in 'Sort by' list and choose 'Ascending'.
        Then Verify data is sorted by the selected item ascending and case sensitively.
        When Undo * Redo for several times.
        Then Work correctly.
        When Save and close document.
        When Reopen document.
        Then Verify data sort is not lost.

# Source: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
    Scenario: AOOTest-347 Sort Options Multiple sort data overlap
        Given Launch application then create a sc document.
        When Input some data into document.
        When Set focus in this data range and click Data-)Sort.
        Then Sort dialog pops up.
        When Select an item in 'Sort by' list then choose Ascending.
        Then Verify data is sorted according to the setting.
        When Undo * Redo for several times.
        Then Work correctly.
        When Input another data into same sheet.
        When Set focus in data2 and click Data-)Sort.
        Then Sort dialog pops up.
        When Select an item in 'Sort by' list then choose Ascending.
        Then Verify data is sorted according to the setting.
        When Save * close document.
        When Reopen document.
        Then Sort is not lost.

# Source: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html
    Scenario: AOOTest-348 Sort Options Multiple sort no data overlap
        Given Launch application then create a sc document.
        When Input some data into document.
        When Set focus in this data range and click Data-)Sort.
        Then Sort dialog pops up.
        When Select an item in 'Sort by' list then choose Ascending.
        Then Verify data is sorted according to the setting.
        When Undo * Redo for several times.
        Then Work correctly.
        When Input another data into same sheet.
        When Set focus in data2 and click Data-)Sort.
        Then Sort dialog pops up.
        When Select an item in 'Sort by' list then choose Ascending.
        Then Verify data is sorted according to the setting.
        When Undo * Redo for several times.
        Then Work correctly.
        When Open Sort dialog and check its setting.
        Then Verify the latter created sort parameter is overwrite the prior sort parameter.
        When Save * close document.
        When Reopen document.
        Then Sort result and parameter are not lost.
