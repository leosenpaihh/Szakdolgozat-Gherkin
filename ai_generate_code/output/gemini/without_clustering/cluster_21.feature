# Cluster: 21
# AI: GEMINI
# Tesztesetek száma: 9

# Source: AOOTest-344_Sort_Options_Direction_Sort_columns.html
Feature: Sort columns in spreadsheet document

  Scenario: Verify sorting columns left to right persists after save and reopen
    Given the user has launched the application and created a spreadsheet document
    When the user inputs data into at least one row
    And the user opens the sort dialog
    And the user selects Left to right sort columns
    And the user checks the range contains row labels
    Then the data should be sorted by the selected item ascending from left to right
    When the user performs undo and redo operations multiple times
    Then the sort state should remain correct
    When the user saves and closes the document
    And the user reopens the document
    Then the sort state should be preserved

# Source: AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html
Feature: Custom sort order based on predefined preferences

Background:
Given the application is launched
And a new spreadsheet document is created

Scenario: Verify custom sort order functionality using copied predefined lists
Given I input the following data into the cells: red, yellow, blue, green, white, black
And I select the cell range
When I navigate to Tools, Options, OpenOffice.org Spreadsheet, and Sort Lists
And I click the Copy button
And I click OK to close the Preferences
And I select the cell range again
And I open the Sort dialog
And I select an item in the Sort by list and choose Ascending
Then the data should be sorted by the selected item in the predefined custom order
And Undo and Redo operations should work correctly
When I save and close the document
And I reopen the document
Then the data sort should not be lost

# Source: AOOTest-340_Sort_Options_Case_sensitive.html
Feature: Sort Options Case Sensitive

  Scenario: Verify case sensitive sorting in spreadsheet document
    Given I launch the application
    And I create a spreadsheet document
    When I input words with upper-case and lower-case first letters in a column
    And I select an item in the Sort by list
    And I choose Ascending
    Then the Sort dialog pops up
    And the data is sorted by the selected item ascending and case sensitively
    When I perform undo and redo multiple times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the data sort is preserved

# Source: AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html
Feature: Sort Options with Multiple Settings

  Scenario: Validate data sorting with multiple settings and undo/redo operations
    Given I launch the application and create a spreadsheet document
    And I input data into the document
    When I select Data from the main menu and click Sort
    Then the Sort dialog should appear
    And I select an item in the Sort by list and choose Ascending
    Then the data should be sorted by the selected item in ascending order
    When I perform Undo and Redo operations multiple times
    Then the application should work correctly
    When I save and close the document
    And I reopen the document
    Then the sort settings should be preserved

# Source: AOOTest-349_Sort_Options_Range_contains_column_labels.html
Feature: Sort Options Range contains column labels

  Scenario: Verify sorting functionality and undo/redo operations in a spreadsheet
    Given the application is launched
    And a new spreadsheet document is created
    When I input data into the spreadsheet
    And I click Data then Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending
    Then the data is sorted by the selected item in ascending order
    When I perform Undo and Redo several times
    Then the operations work correctly
    When I copy the same data into another sheet
    And I select the same item in the Sort by list and choose Ascending
    Then the data is sorted by the selected item in ascending order
    When I perform Undo and Redo several times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the sort state is not lost

# Source: AOOTest-346_Sort_Options_Language.html
Feature: Sort Options Language

Scenario: Sort data with Chinese characters in ascending order
Given I launch the application and create a spreadsheet document
When I input Chinese character data into the document
And I open the sort dialog
And I select an item in the Sort by list and choose Ascending
Then the data should be sorted by the selected item in ascending and Pinyin order
And I perform Undo and Redo operations multiple times
Then the operations should work correctly
When I save and close the document
And I reopen the document
Then the data sort state should be preserved

# Source: AOOTest-345_Sort_Options_Include_formats.html
Feature: Sort Options Include Formats

  Scenario: Sort data with and without formats
    Given I launch the application and create a spreadsheet document
    And I input data including different currency formats
    When I open the sort dialog
    And I select Units in Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending including its format
    And I perform Undo and Redo multiple times and verify they work correctly
    And I copy the original data to another sheet
    When I select Units in Sort first by list and choose Ascending
    Then the data is sorted by the selected item ascending without its format
    And I perform Undo and Redo multiple times and verify they work correctly
    And I save and close the document
    When I reopen the document
    Then the data sort is preserved

# Source: AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html
Feature: Support 1024 Columns Sort Options with Multiple Settings

  Scenario: Verify sorting functionality with multiple settings in a document
    Given I launch the application and create a spreadsheet document
    When I input some data and click Data in the main menu
    And I select Sort
    Then a Sort dialog should pop up
    When I select an item in the Sort by list and choose Ascending
    Then the data should be sorted by the selected item in ascending order
    When I perform Undo and Redo operations several times
    Then the operations should work correctly
    When I save and close the document
    And I reopen the document
    Then the sort settings should be preserved

# Source: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html
Feature: Sort Options Custom sort order Predefined in preferences New list

Background:
Given the user is in the Sort Lists configuration menu
When the user clicks the New button
And the user inputs 'red yellow blue green white black' in the Entries field
And the user clicks the Add button
And the user clicks OK to close the Options dialog

Scenario: Verify custom sort order functionality in OpenOffice Calc
Given a new spreadsheet document is created
When the user inputs data into the spreadsheet
And the user triggers the Sort dialog
And the user selects an item in 'Sort first by' and chooses 'Ascending'
Then the data is sorted by the selected item in alphabetical order
And Undo and Redo operations work correctly
When the user copies the original data to another sheet
And the user selects an item in the 'Sort by' list and chooses 'Ascending'
Then the data is sorted by the selected item in the custom order
And Undo and Redo operations work correctly
When the user saves and closes the document
And the user reopens the document
Then the data sort order is preserved

