# Cluster: 102
# Referencia: szabalyalapu
# Tesztesetek száma: 3

Feature: Cluster 102

# Source: AOOTest-341_Sort_Options_Copy_sort_results_to.html
    Scenario: AOOTest-341 Sort Options Copy sort results to
        Given Launch application then create a sc document.
        When Input some data.
        When Select an item in 'Sort by' list and choose 'Ascending'.
        When Undo * Redo for several times.
        When Move focus to another sheet then select a cell range.
        When Set focus to the original data.
        When Select an item in 'Sort by' list and choose 'Ascending'.
        When Undo * Redo for several times.
        When Save and close document.
        When Reopen document.
        Then Verify data sort is not lost.

# Source: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
    Scenario: AOOTest-347 Sort Options Multiple sort data overlap
        Given Launch application then create a sc document.
        When Input some data into document.
        When Set focus in this data range and click Data-)Sort.
        When Select an item in 'Sort by' list then choose Ascending.
        When Undo * Redo for several times.
        When Input another data into same sheet.
        When Set focus in data2 and click Data-)Sort.
        When Select an item in 'Sort by' list then choose Ascending.
        When Save * close document.
        When Reopen document.
        Then Sort is not lost.

# Source: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html
    Scenario: AOOTest-348 Sort Options Multiple sort no data overlap
        Given Launch application then create a sc document.
        When Input some data into document.
        When Set focus in this data range and click Data-)Sort.
        When Select an item in 'Sort by' list then choose Ascending.
        When Undo * Redo for several times.
        When Input another data into same sheet.
        When Set focus in data2 and click Data-)Sort.
        When Select an item in 'Sort by' list then choose Ascending.
        When Undo * Redo for several times.
        When Open Sort dialog and check its setting.
        When Save * close document.
        When Reopen document.
        Then Sort result and parameter are not lost.
