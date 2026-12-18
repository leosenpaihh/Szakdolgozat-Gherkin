# Csoport: 21
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-344_Sort_Options_Direction_Sort_columns.html
# Teszt: AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html
# Teszt: AOOTest-340_Sort_Options_Case_sensitive.html
# Teszt: AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html
# Teszt: AOOTest-349_Sort_Options_Range_contains_column_labels.html
# Teszt: AOOTest-346_Sort_Options_Language.html
# Teszt: AOOTest-345_Sort_Options_Include_formats.html
# Teszt: AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html
# Teszt: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html

Feature: Sorting Options in Spreadsheet

  Background:
    Given the user launches the application and creates a new spreadsheet document

  Scenario: Sort columns left to right
    When the user inputs some data in one row
    Then the sort dialog pops up
    When the user selects left to right in options and checks that the range contains row labels
    Then the data is sorted by the selected item ascending from left to right
    When the user performs undo and redo several times
    Then it works correctly
    When the user saves and closes the document
    And the user reopens the document
    Then the sort is not lost

  Scenario: Custom sort order predefined in preferences
    When the user inputs the data into cells: red yellow blue green white black
    And the user selects the cell range
    And the user clicks Tools -> Options -> OpenOffice.org Spreadsheet -> Sort Lists
    And the user clicks the Copy button
    Then the color list is copied to Lists field
    And the user clicks OK to close Preferences
    When the user inputs some data
    Then the sort dialog pops up
    When the user selects an item in 'Sort by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending in alphabet order
    When the user performs undo and redo several times
    Then it works correctly
    When the user copies original data to another sheet
    When the user selects the item in 'Sort by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending in custom order
    When the user performs undo and redo several times
    Then it works correctly
    When the user saves and closes the document
    And the user reopens the document
    Then the data sort is not lost

  Scenario: Case sensitive sorting
    When the user inputs words with upper-case and lower-case first letters in one column
    Then the sort dialog pops up
    When the user selects an item in 'Sort by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending and case sensitively
    When the user performs undo and redo several times
    Then it works correctly
    When the user saves and closes the document
    And the user reopens the document
    Then the data sort is not lost

  Scenario: Multiple settings for sorting
    When the user inputs some data and clicks Data -> Sort in the main menu
    Then the sort dialog pops up
    When the user selects an item in 'Sort by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending
    When the user performs undo and redo several times
    Then it works correctly
    When the user saves and closes the document
    And the user reopens the document
    Then the sort is not lost

  Scenario: Range contains column labels
    When the user inputs some data and clicks Data -> Sort in the main menu
    Then the sort dialog pops up
    When the user selects an item in 'Sort by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending
    When the user performs undo and redo several times
    Then it works correctly
    When the user copies the same data into another sheet
    When the user selects the same item in 'Sort by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending
    When the user performs undo and redo several times
    Then it works correctly
    When the user saves and closes the document
    And the user reopens the document
    Then the sort is not lost

  Scenario: Sorting with language settings
    When the user inputs some Chinese character data
    Then the sort dialog pops up
    When the user selects an item in 'Sort by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending in Pinyin order
    When the user performs undo and redo several times
    Then it works correctly
    When the user saves and closes the document
    And the user reopens the document
    Then the data sort is not lost

  Scenario: Include formats during sorting
    When the user inputs data with different Currency settings
    Then the sort dialog pops up
    When the user selects Units in 'Sort by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending and includes its format
    When the user copies the original data to another sheet
    When the user selects Units in 'Sort first by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending without its format
    When the user performs undo and redo several times
    Then it works correctly
    When the user saves and closes the document
    And the user reopens the document
    Then the data sort is not lost

  Scenario: Supporting 1024 columns sorting
    When the user inputs some data and clicks Data -> Sort in the main menu
    Then the sort dialog pops up
    When the user selects an item in 'Sort by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending
    When the user performs undo and redo several times
    Then it works correctly
    When the user saves and closes the document
    And the user reopens the document
    Then the sort is not lost

  Scenario: Creating a new list in custom sort order
    When the user clicks Tools -> Options -> OpenOffice Calc -> Sort Lists
    And the user clicks the New button
    And the user inputs custom order in Entries field: red yellow blue green white black
    And the user clicks Add button
    And the user clicks OK to close Options
    When the user inputs some data
    Then the sort dialog pops up
    When the user selects an item in 'Sort first by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending in alphabet order
    When the user performs undo and redo several times
    Then it works correctly
    When the user copies original data to another sheet
    When the user selects an item in 'Sort by' list and chooses 'Ascending'
    Then the data is sorted by the selected item ascending in custom order
    When the user performs undo and redo several times
    Then it works correctly
    When the user saves and closes the document
    And the user reopens the document
    Then the data sort is not lost
