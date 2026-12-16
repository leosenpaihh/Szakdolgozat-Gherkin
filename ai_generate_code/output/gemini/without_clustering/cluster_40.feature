# Cluster: 40
# AI: GEMINI
# Tesztesetek száma: 5

# Source: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
Feature: Sort Criteria with Multiple Levels

Background:
Given the application is launched
And a spreadsheet document is created
And data is populated in the document

Scenario: Verify multi-level sorting functionality
When the user clicks Data then Sort in the main menu
And selects an item in Sort by list as Ascending
And clicks OK
Then the data is sorted by the selected item ascending
When the user performs Undo and Redo operations multiple times
Then the operations work correctly
And the user saves and closes the document
When the user re-opens the document
And selects the data
And clicks Data then Sort
And changes another item in Then by list to Descending
And clicks OK
Then the data is sorted first by the item from step 3 ascending and then by the item from step 7 descending
When the user clicks Data then Sort
And adds another level of sorting in the third by field as Descending
And clicks OK
Then the data is sorted first by the item from step 3 ascending and then by the item from step 7 descending and then by the item from step 8 descending
When the user performs Undo and Redo operations
Then the operations work correctly
And the user saves and closes the document
When the user reopens the document
Then the data sort state is preserved

# Source: AOOTest-339_Sort_Criteria_Sort_third_by.html
Feature: Sort Criteria Sort third by

  Scenario: Verify sorting data by multiple criteria including third level
    Given I launch the application and create a spreadsheet document
    And I input some data
    When I click Data then Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending and click OK
    Then the data is sorted by the selected item ascending
    When I perform Undo and Redo several times
    Then the operations work correctly
    And I save and close the document
    When I re-open the document and select the data and click Data then Sort
    And in the Sort dialog I change another item in the Then by list and choose Descending and click OK
    Then the data is sorted first by the item from the Sort by list ascending and then by the item from the Then by list descending
    When I click Data then Sort
    Then the data is sorted first by the item from the Sort by list ascending, then by the item from the Then by list descending, and finally by the item from the second Then by list descending
    When I perform Undo and Redo
    Then the operations work correctly
    And I save and close the document
    When I reopen the document
    Then the data sort state is preserved

# Source: AOOTest-337_Sort_Criteria_Sort_first_by.html
Feature: Sort Criteria Sort first by

Scenario: Sort data in document by criteria
Given I launch the application
And I create a spreadsheet document
And I input some data
When I click Data then Sort in the main menu
Then the Sort dialog pops up
When I select an item in the Sort by list
And I choose Ascending
And I click OK
Then the data is sorted by the selected item ascending
When I perform Undo and Redo several times
Then the actions work correctly
When I save and close the document
And I re-open the document
And I select the data
And I click Data then Sort in the main menu
And I change another item in the Sort by list
And I choose Descending
And I click OK
Then the data is sorted by the selected item descending

# Source: AOOTest-338_Sort_Criteria_Sort_second_by.html
Feature: Sort criteria second by

  Scenario: Verify sorting by second criteria
    Given I launch the application and create a spreadsheet document
    And I input data into the spreadsheet
    When I navigate to Data then Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending and click OK
    Then the data is sorted by the selected item in ascending order
    And I perform undo and redo operations several times
    And the undo and redo operations work correctly
    And I save and close the document
    And I re-open the document and select the data and click Data then Sort
    When I select an item in the Then by list and choose Descending and click OK
    Then the data is sorted first by the item selected in the Sort by list in ascending order
    And the data is sorted second by the item selected in the Then by list in descending order

# Source: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
Feature: Support 1024 Columns Sort Criteria

  Scenario: Sort data in spreadsheet document by multiple criteria
    Given the application is launched
    And a new spreadsheet document is created
    And some data is input into the spreadsheet
    When I select Data then Sort from the main menu
    Then the Sort dialog pops up
    When I select an item in Sort by list
    And I choose Ascending order
    And I click OK
    Then the data is sorted by the selected item in ascending order
    When I perform Undo and Redo actions several times
    Then the actions work correctly
    And I save and close the document
    When I re-open the document
    And I select the data
    And I select Data then Sort from the main menu
    When I change the item in Sort by list
    And I choose Descending order
    And I click OK
    Then the data is sorted by the selected item in descending order

