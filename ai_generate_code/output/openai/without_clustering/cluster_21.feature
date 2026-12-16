# Cluster: 21
# AI: OPENAI
# Tesztesetek száma: 9

# Source: AOOTest-344_Sort_Options_Direction_Sort_columns.html
Feature: Sort Options Direction

  Background:
    Given the application is launched
    And a new document is created

  Scenario: Sort columns from left to right
    When input some data in one row
    Then the sort dialog pops up
    When in Options, select "Left to right" to sort columns and check range contains row labels
    Then verify data is sorted by the selected item ascending from left to right
    When undo and redo for several times
    Then it works correctly
    When the document is saved and closed
    And the document is reopened
    Then the sort is not lost

# Source: AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html
Feature: Custom Sort Order Predefined in Preferences

  Background: 
    Given Launch application then create a sc document
    And Input some data

  Scenario: Sorting the data in ascending order
    When Select an item in 'Sort by' list and choose 'Ascending'
    Then Sort dialog pops up
    And Verify data is sorted by the selected item ascending in alphabet order
    And Undo * Redo for several times
    Then Work correctly

  Scenario: Sorting the data in custom order
    When Copy original data to another sheet
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending in custom order
    And Undo * Redo for several times
    Then Work correctly

  Scenario: Reopening the document
    When Save and close document
    And Reopen document
    Then Verify data sort is not lost

# Source: AOOTest-340_Sort_Options_Case_sensitive.html
Feature: AOO Test 340 - Sort Options Case Sensitivity

  Background:
    Given the application is launched
    And a new document is created

  Scenario: Sorting words by case sensitivity
    When I input some words with upper-case and lower-case first letters in one column
    Then the sort dialog pops up
    When I select an item in the "Sort by" list and choose "Ascending"
    Then the data should be sorted by the selected item in ascending order and case sensitively
    When I perform undo and redo several times
    Then it should work correctly
    When I save and close the document
    And I reopen the document
    Then the data sort should not be lost

# Source: AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html
Feature: Sort Options in Application

  Background:
    Given the application is launched
    And a new document is created

  Scenario: Verify sorting functionality with multiple settings
    When input data is added and "Data -> Sort" is clicked on the main menu
    Then the sort dialog should pop up
    When an item is selected in the "Sort by" list and "Ascending" is chosen
    Then the data should be sorted by the selected item in ascending order
    When undo and redo actions are performed several times
    Then it should work correctly
    When the document is saved and closed
    And the document is reopened
    Then the sort should not be lost

# Source: AOOTest-349_Sort_Options_Range_contains_column_labels.html
Feature: Sort Options Range Contains Column Labels

  Background:
    Given the application is launched
    And a new document is created

  Scenario: Sorting data by selected item in ascending order
    When I input some data
    And I click on "Data" then "Sort" in the main menu
    Then the sort dialog pops up
    When I select an item in the "Sort by" list and choose "Ascending"
    Then the data should be sorted by the selected item in ascending order
    And I perform undo and redo several times
    Then it should work correctly
    When I copy the same data into another sheet
    And I select the same item in the "Sort by" list and choose "Ascending" again
    Then the data should be sorted by the selected item in ascending order
    And I perform undo and redo several times
    Then it should work correctly
    When I save and close the document
    And I reopen the document
    Then the sort should not be lost

# Source: AOOTest-346_Sort_Options_Language.html
Feature: Sort Options in Language

  Background:
    Given the application is launched
    And a new document is created

  Scenario: Sorting data by selected item in ascending order
    When some data is input, for example, some Chinese character data
    Then the sort dialog pops up
    When an item is selected in the 'Sort by' list and 'Ascending' is chosen
    Then the data is sorted by the selected item in ascending order and in Pinyin order
    When undo and redo actions are performed several times
    Then the actions work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost

# Source: AOOTest-345_Sort_Options_Include_formats.html
Feature: Sort Options Include Formats

  Background:
    Given Launch application then create a sc document
    And Input some data including format, for example, data with different Currency setting

  Scenario: Sort data by Units in ascending order with format included
    When Sort dialog pops up
    And Select Units in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and include its format
    And Undo * Redo for several times
    Then Work correctly

  Scenario: Sort data by Units in ascending order without format
    When Select Units in 'Sort first by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and without its format
    And Undo * Redo for several times
    Then Work correctly

  Scenario: Document handling
    When Copy the original data to another sheet
    And Save and close document
    And Reopen document
    Then Verify data sort is not lost

# Source: AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html
Feature: Support for 1024 Columns Sort Options with Multiple Settings

  Background:
    Given the application is launched
    And a new sc document is created

  Scenario: Sort data by selected item in ascending order
    When some data is inputted
    And "Data" is clicked in the main menu and then "Sort"
    Then the sort dialog pops up
    When an item is selected in the "Sort by" list and "Ascending" is chosen
    Then the data is sorted by the selected item in ascending order
    When undo and redo are performed several times
    Then the operations work correctly
    When the document is saved and closed
    And the document is reopened
    Then the sort is not lost

# Source: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html
Feature: Custom Sort Order in Preferences

  Background:
    Given Launch Applications then create a spread sheet document
    And Input some data

  Scenario: Predefined custom sort order works correctly
    When I click Tools -> Options -> OpenOffice Calc -> Sort Lists
    And I click the New button
    And I input custom order in Entries field with 'red yellow blue green white black'
    And I click the Add button
    And I click OK to close Options
    Then the Sort dialog pops up
    And I select an item in 'Sort first by' list and choose 'Ascending'
    Then I verify data is sorted by the selected item ascending in alphabet order
    And I undo and redo for several times
    Then it works correctly
    And I copy original data to another sheet
    And I select an item in 'Sort by' list and choose 'Ascending'
    Then I verify data is sorted by the selected item ascending in custom order
    And I undo and redo for several times
    Then it works correctly
    And I save and close the document
    When I reopen the document
    Then I verify data sort is not lost

