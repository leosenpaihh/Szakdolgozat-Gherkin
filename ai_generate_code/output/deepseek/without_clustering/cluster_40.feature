# Cluster: 40
# AI: DEEPSEEK
# Tesztesetek száma: 5

# Source: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
Feature: Sort data in a spreadsheet document using multiple sort criteria

Scenario: Sort data by multiple criteria and verify persistence
  Given the application is launched
  And a spreadsheet document is created
  When I input some data
  And I click Sort in the main menu
  Then the Sort dialog pops up
  When I select an item in the Sort by list
  And I choose Ascending
  And I click OK
  Then the data is sorted by the selected item ascending
  When I perform Undo and Redo several times
  Then the operations work correctly
  When I save and close the document
  And I re-open the document
  And I select the data
  And I click Sort in the main menu
  And I change another item in the Then by list
  And I choose Descending
  And I click OK
  Then the data is sorted first by the selected item in step 3 ascending then sorted by the selected item in step 7 descending
  When I click Sort in the main menu
  Then the data is sorted first by the selected item in step 3 ascending then sorted by the selected item in step 7 descending then sorted by the selected item in step 8 descending
  When I perform Undo and Redo
  Then the operations work correctly
  When I save and close the document
  And I reopen the document
  Then the data sort is not lost

# Source: AOOTest-339_Sort_Criteria_Sort_third_by.html
Feature: Sort Criteria Sort third by

Scenario: Sort data using Sort by, Then by, and third sort criteria
Given Launch application then create a sc document
When Input some data then click Data-Sort in main menu
Then Sort dialog pops up
When Select an item in 'Sort by' list and choose 'Ascending' then click OK
Then Verify data is sorted by the selected item ascending
When Undo and Redo for several times
Then Work correctly
When Save and close document
And Re-open document and select the data and click Data-Sort again
Then Sort dialog pops up
When In Sort dialog, change another item in 'Then by' list and choose 'Descending' and click OK
Then Verify data is sorted first by the selected item in step3 ascending then sorted by selected item in step7 descending
When Click Data-Sort
Then Verify data is sorted first by the selected item in step3 ascending then sorted by selected item in step7 descending then sorted by selected item in step8 descending
When Undo and Redo
Then Work correctly
When Save and close document
And Reopen document
Then Verify data sort is not lost

# Source: AOOTest-337_Sort_Criteria_Sort_first_by.html
Feature: Sort Criteria Sort First By

  Scenario: Verify sort by criteria with ascending and descending order
    Given Launch application then create a sc document
    When Input some data then click Data->Sort in main menu
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending' then click OK
    Then Verify data is sorted by the selected item ascending
    When Undo * Redo for several times
    Then Work correctly
    When Save and close document
    And Re-open document and select the data and click Data->Sort again
    And In Sort dialog, change another item in 'Sort by' list and choose 'Descending' and click OK
    Then Verify data is sorted by the selected item descending

# Source: AOOTest-338_Sort_Criteria_Sort_second_by.html
Feature: AOOTest-338 Sort Criteria Sort second by

Scenario: Sort data by primary ascending and secondary descending criteria
Given launch application then create a sc document
When input some data then click Data->Sort in main menu
Then Sort dialog pops up
When select an item in 'Sort by' list and choose 'Ascending' then click OK
Then verify data is sorted by the selected item ascending
When undo and redo for several times
Then work correctly
When save and close document
And re-open document and select the data and click Data->Sort again
And in Sort dialog, select another item in 'Then by' list and choose 'Descending' then click OK
Then verify data is sorted first by the selected item in step3 ascending then sorted second by the selected item in step 7 descending

# Source: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
Feature: Sort data with 1024 columns sort criteria

  Scenario: Sort first by an item ascending and then by another item descending
    Given I launch the application and create a sc document
    When I input some data and click Data-Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending and click OK
    Then the data is sorted by the selected item ascending
    When I undo and redo for several times
    Then the undo and redo work correctly
    When I save and close the document
    And I re-open the document and select the data and click Data-Sort again
    And I change another item in the Sort by list and choose Descending and click OK
    Then the data is sorted by the selected item descending

