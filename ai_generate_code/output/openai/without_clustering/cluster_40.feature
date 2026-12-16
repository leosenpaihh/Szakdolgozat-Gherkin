# Cluster: 40
# AI: OPENAI
# Tesztesetek száma: 5

# Source: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
Feature: Sort Criteria in Application

  Background: 
    Given the application is launched
    And a document is created

  Scenario: Verify data sorting functionality
    When input some data
    And click Data-)Sort in main menu
    Then the sort dialog pops up
    When select an item in 'Sort by' list and choose 'Ascending' then click OK
    Then verify data is sorted by the selected item ascending
    When Undo * Redo for several times
    Then work correctly
    When save and close the document
    And re-open the document and select the data and click Data-)Sort again
    When in Sort dialog, change another item in 'Then by' list and choose 'Descending' and click OK
    Then verify data is sorted first by the selected item ascending then sorted by selected item in descending
    When click Data-)Sort
    Then verify data is sorted first by the selected item ascending then sorted by selected item descending then sorted by selected item in descending
    When Undo * Redo
    Then work correctly
    When save and close document
    And reopen document
    Then verify data sort is not lost

# Source: AOOTest-339_Sort_Criteria_Sort_third_by.html
Feature: Sort Criteria Functionality

  Background:
    Given the application is launched
    And a new document is created

  Scenario: Sorting data with multiple criteria
    When input some data
    And click Data-)Sort in the main menu
    Then the Sort dialog pops up
    When select an item in 'Sort by' list and choose 'Ascending' then click OK
    Then verify data is sorted by the selected item ascending
    When Undo and Redo several times
    Then it works correctly
    When save and close the document
    And re-open the document
    And select the data and click Data-)Sort again
    When in Sort dialog, change another item in 'Then by' list and choose 'Descending' and click OK
    Then verify data is sorted first by the selected item ascending then sorted by the selected item descending
    When click Data-)Sort
    Then verify data is sorted first by the selected item ascending then sorted by the selected item descending then sorted by the selected item descending
    When Undo and Redo
    Then it works correctly
    When save and close the document
    And reopen the document
    Then verify data sort is not lost

# Source: AOOTest-337_Sort_Criteria_Sort_first_by.html
Feature: Sort Criteria Functionality

  Background:
    Given the application is launched
    And a SC document is created

  Scenario: Sort data in ascending order
    When input some data
    And click Data-)Sort in the main menu
    Then the Sort dialog pops up
    When select an item in 'Sort by' list and choose 'Ascending' then click OK
    Then verify data is sorted by the selected item ascending
    When undo and redo for several times
    Then it works correctly
    When save and close the document
    When re-open the document and select the data and click Data-)Sort again
    Then the Sort dialog opens

  Scenario: Sort data in descending order
    When change another item in 'Sort by' list and choose 'Descending' and click OK
    Then verify data is sorted by the selected item descending

# Source: AOOTest-338_Sort_Criteria_Sort_second_by.html
Feature: Sort Criteria Functionality

  Background:
    Given the application is launched
    And a sc document is created
    And some data is entered

  Scenario: Sorting data by multiple criteria
    When I click on Data-→Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in the 'Sort by' list and choose 'Ascending' and click OK
    Then the data is sorted by the selected item in ascending order
    When I perform Undo and Redo several times
    Then it works correctly
    When I save and close the document
    And I re-open the document
    And I select the data and click on Data-→Sort again
    When I select another item in the 'Then by' list and choose 'Descending' and click OK
    Then the data is sorted first by the selected item in ascending order and then sorted second by the selected item in descending order

# Source: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
Feature: Support for sorting with 1024 columns

  Background:
    Given the application is launched
    And a new document is created

  Scenario: Sorting data by selected criteria
    When input some data
    And click Data -> Sort in the main menu
    Then the Sort dialog pops up
    When select an item in 'Sort by' list and choose 'Ascending' then click OK
    Then verify data is sorted by the selected item ascending
    When undo and redo for several times
    Then it works correctly
    And save and close the document
    When re-open the document and select the data and click Data -> Sort again
    When in Sort dialog, change another item in 'Sort by' list and choose 'Descending' and click OK
    Then verify data is sorted by the selected item descending

