# Cluster: 40
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 5

Feature: Cluster 40

# Source: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
    Scenario: AOOTest-335 1M Rows Sort Criteria Sort third by
        Given Launch application then create a sc document.
        When Input some data then click Data-)Sort in main menu.
        Then Sort dialog pops up.
        When Select an item in 'Sort by' list and choose 'Ascending' then click OK.
        Then Verify data is sorted by the selected item ascending.
        When Undo * Redo for several times.
        Then Work correctly.
        When Save and close document.
        When Re-open document and select the data and click Data-)Sort again.
        When In Sort dialog, change another item in 'Then by' list and choose 'Descending' and click OK.
        Then Verify data is sorted first by the selected item in step 3 ascending then sorted by selected item in step7 descending.
        When Click Data-)Sort.
        Then Verify data is sorted first by the selected item in step 3 ascending then sorted by selected item in step7 descending then sorted by selected item in step 8 descending.
        When Undo * Redo.
        Then Work correctly.
        When Save and close document.
        When Reopen document.
        Then Verify data sort is not lost.

# Source: AOOTest-339_Sort_Criteria_Sort_third_by.html
    Scenario: AOOTest-339 Sort Criteria Sort third by
        Given Launch application then create a sc document.
        When Input some data then click Data-)Sort in main menu.
        Then Sort dialog pops up.
        When Select an item in 'Sort by' list and choose 'Ascending' then click OK.
        Then Verify data is sorted by the selected item ascending.
        When Undo * Redo for several times.
        Then Work correctly.
        When Save and close document.
        When Re-open document and select the data and click Data-)Sort again.
        When In Sort dialog, change another item in 'Then by' list and choose 'Descending' and click OK.
        Then Verify data is sorted first by the selected item in step3 ascending then sorted by selected item in step7 descending.
        When Click Data-)Sort.
        Then Verify data is sorted first by the selected item in step3 ascending then sorted by selected item in step7 descending then sorted by selected item in step8 descending.
        When Undo * Redo.
        Then Work correctly.
        When Save and close document.
        When Reopen document.
        Then Verify data sort is not lost.

# Source: AOOTest-337_Sort_Criteria_Sort_first_by.html
    Scenario: AOOTest-337 Sort Criteria Sort first by
        Given Launch application then create a sc document.
        When Input some data then click Data-)Sort in main menu.
        Then Sort dialog pops up.
        When Select an item in 'Sort by' list and choose 'Ascending' then click OK.
        Then Verify data is sorted by the selected item ascending.
        When Undo * Redo for several times.
        Then Work correctly.
        When Save and close document.
        When Re-open document and select the data and click Data-)Sort again.
        When In Sort dialog, change another item in 'Sort by' list and choose 'Descending' and click OK.
        Then Verify data is sorted by the selected item descending.

# Source: AOOTest-338_Sort_Criteria_Sort_second_by.html
    Scenario: AOOTest-338 Sort Criteria Sort second by
        Given Launch application then create a sc document.
        When Input some data then click Data-)Sort in main menu.
        Then Sort dialog pops up.
        When Select an item in 'Sort by' list and choose 'Ascending' then click OK.
        Then Verify data is sorted by the selected item ascending.
        When Undo * Redo for several times.
        Then Work correctly.
        When Save and close document.
        When Re-open document and select the data and click Data-)Sort again.
        When In Sort dialog, select another item in 'Then by' list and choose 'Descending' then click OK.
        Then Verify data is sorted first by the selected item in step3 ascending then sorted second by the selected item in step 7 descending.

# Source: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
    Scenario: AOOTest-350 Support 1024ColumnsSort Criteria Sort first by
        Given Launch application then create a sc document.
        When Input some data then click Data-)Sort in main menu.
        Then Sort dialog pops up.
        When Select an item in 'Sort by' list and choose 'Ascending' then click OK.
        Then Verify data is sorted by the selected item ascending.
        When Undo * Redo for several times.
        Then Work correctly.
        When Save and close document.
        When Re-open document and select the data and click Data-)Sort again.
        When In Sort dialog, change another item in 'Sort by' list and choose 'Descending' and click OK.
        Then Verify data is sorted by the selected item descending.
