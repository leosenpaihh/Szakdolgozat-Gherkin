# Cluster: 21
# AI: DEEPSEEK
# Tesztesetek száma: 9

# Source: AOOTest-344_Sort_Options_Direction_Sort_columns.html
Feature: Sort Options Direction Sort columns

Scenario: Verify sorting columns left to right with row labels and persistence
Given the application is launched and a sc document is created
When some data is input in one row
Then the Sort dialog pops up
When in Options, Left to right (sort columns) is selected and range contains row labels is checked
Then the data is sorted by the selected item ascending from left to right
When Undo and Redo are performed several times
Then they work correctly
When the document is saved and closed
And the document is reopened
Then the sort is not lost

# Source: AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html
Feature: Custom sort order predefined in preferences - copy list from document

Scenario: Copy a custom sort list from a spreadsheet to Preferences
Given a spreadsheet document is created
And data such as red yellow blue green white black is entered into cells
When the cell range is selected
And Tools - Options - OpenOffice.org Spreadsheet - Sort Lists is clicked
And the Copy button is clicked
Then the color list is copied to the Lists field
And clicking OK closes the Preferences dialog

# Source: AOOTest-340_Sort_Options_Case_sensitive.html
Feature: Sort Options Case Sensitive

Scenario: Sort data case sensitively and verify persistence
  Given Launch application then create a sc document
  When In one column, Input some words which the first letter is upper-case and lower-case
  And Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending and case sensitively
  When Undo and Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Verify data sort is not lost

# Source: AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html
Feature: Sort Options with Multiple Settings

Scenario: Verify sorting with undo and redo operations
  Given Launch application then create a sc document
  When Input some data then click Data-Sort in main menu
  Then Sort dialog pops up
  When Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending
  When Undo and Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Sort is not lost

# Source: AOOTest-349_Sort_Options_Range_contains_column_labels.html
Feature: Sort Options Range contains column labels

Scenario: Verify sort by column labels works correctly
  Given I launch the application and create a sc document
  When I input some data and click Data->Sort in the main menu
  Then the Sort dialog pops up
  When I select an item in the "Sort by" list and choose "Ascending"
  Then data is sorted by the selected item ascending
  When I undo and redo for several times
  Then it works correctly
  When I copy the same data into another sheet
  And I select the same item in the "Sort by" list and choose "Ascending"
  Then data is sorted by the selected item ascending
  When I undo and redo for several times
  Then it works correctly
  When I save and close the document
  And I reopen the document
  Then the sort is not lost

# Source: AOOTest-346_Sort_Options_Language.html
Feature: Sort Options Language

Scenario: Verify sorting Chinese character data in ascending Pinyin order
Given the application is launched and a sc document is created
When I input some data including Chinese character data
Then the Sort dialog pops up
When I select an item in the "Sort by" list and choose "Ascending"
Then the data is sorted by the selected item ascending and in Pinyin order
When I undo and redo several times
Then the operations work correctly
When I save and close the document
And I reopen the document
Then the data sort is not lost

# Source: AOOTest-345_Sort_Options_Include_formats.html
Feature: Sort Options Include Formats

  Scenario: Verify sorting by units including formats
    Given the application is launched and a sc document is created
    When data with different Currency settings is entered
    Then the Sort dialog pops up
    When Units is selected in the Sort by list and Ascending is chosen
    Then data is sorted by the selected item ascending and includes its format
    When Undo and Redo are performed several times
    Then they work correctly

  Scenario: Verify sorting by units without formats after copying data
    Given the original data is copied to another sheet
    When Units is selected in the Sort first by list and Ascending is chosen
    Then data is sorted by the selected item ascending and without its format
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then data sort is not lost

# Source: AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html
Feature: Sort functionality with multiple settings

Scenario: Verify sort options and persistence
Given Launch application then create a sc document
When Input some data then click Data-Sort in main menu
Then Sort dialog pops up
When Select an item in 'Sort by' list and choose 'Ascending'
Then Verify data is sorted by the selected item ascending
When Undo and Redo for several times
Then Work correctly
When Save and close document
And Reopen document
Then Sort is not lost

# Source: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html
Feature: Custom sort order predefined in preferences

Scenario: Sort data using a custom sort list
  Given I launch Applications and create a spreadsheet document
  When I click Tools - Options - OpenOffice Calc - Sort Lists
  And I click the New button
  And I input a custom order in the Entries field, for example, 'red yellow blue green white black'
  And I click the Add button
  And I click OK to close Options
  And I input some data
  And the Sort dialog pops up
  And I select an item in the 'Sort first by' list and choose 'Ascending'
  Then the data is sorted by the selected item ascending in alphabet order
  When I undo and redo several times
  Then it works correctly
  When I copy the original data to another sheet
  And I select an item in the 'Sort by' list and choose 'Ascending'
  Then the data is sorted by the selected item ascending in custom order
  When I undo and redo several times
  Then it works correctly
  When I save and close the document
  And I reopen the document
  Then the data sort is not lost

