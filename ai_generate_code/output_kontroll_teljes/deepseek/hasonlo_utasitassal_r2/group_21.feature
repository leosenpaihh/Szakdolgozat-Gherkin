# Csoport: 21
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-344_Sort_Options_Direction_Sort_columns.html
# Teszt: AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html
# Teszt: AOOTest-340_Sort_Options_Case_sensitive.html
# Teszt: AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html
# Teszt: AOOTest-349_Sort_Options_Range_contains_column_labels.html
# Teszt: AOOTest-346_Sort_Options_Language.html
# Teszt: AOOTest-345_Sort_Options_Include_formats.html
# Teszt: AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html
# Teszt: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html

Feature: Sort Options

  Background:
    Given the application is launched
    And a spreadsheet document is created

  Scenario: Sort columns left to right with range contains row labels
    Given data is entered in one row
    When the Sort dialog is opened
    And Left to right (sort columns) is selected in Options
    And range contains row labels is checked
    Then data is sorted by the selected item ascending from left to right
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the sort is not lost

  Scenario: Custom sort order with predefined list copied from preferences
    Given data with colors is entered into cells
    When the cell range is selected
    And Tools-Options-OpenOffice.org Spreadsheet-Sort Lists is opened
    And the Copy button is clicked
    Then the color list is copied to the Lists field
    When OK is clicked to close Preferences
    And an item is selected in the Sort by list with Ascending
    Then data is sorted by the selected item ascending in alphabet order
    When Undo and Redo are performed several times
    Then they work correctly
    When the original data is copied to another sheet
    And an item is selected in the Sort by list with Ascending
    Then data is sorted by the selected item ascending in custom order
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost

  Scenario: Case sensitive sort
    Given words with upper-case and lower-case first letters are entered in one column
    When the Sort dialog is opened
    And an item is selected in the Sort by list with Ascending
    Then data is sorted by the selected item ascending and case sensitively
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost

  Scenario: Sort with 1M rows and multiple settings
    Given data is entered
    When Data-Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the Sort by list with Ascending
    Then data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the sort is not lost

  Scenario: Range contains column labels
    Given data is entered
    When Data-Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the Sort by list with Ascending
    Then data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the same data is copied into another sheet
    And the same item is selected in the Sort by list with Ascending
    Then data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the sort is not lost

  Scenario: Sort with language option
    Given Chinese character data is entered
    When the Sort dialog is opened
    And an item is selected in the Sort by list with Ascending
    Then data is sorted by the selected item ascending and in Pinyin order
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost

  Scenario: Sort with include formats option
    Given data including format with different Currency settings is entered
    When the Sort dialog is opened
    And Units is selected in the Sort by list with Ascending
    Then data is sorted by the selected item ascending and includes its format
    When Undo and Redo are performed several times
    Then they work correctly
    When the original data is copied to another sheet
    And Units is selected in the Sort first by list with Ascending
    Then data is sorted by the selected item ascending and without its format
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost

  Scenario: Sort with 1024 columns and multiple settings
    Given data is entered
    When Data-Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the Sort by list with Ascending
    Then data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the sort is not lost

  Scenario: Custom sort order with new list in preferences
    Given Tools-Options-OpenOffice Calc-Sort Lists is opened
    And the New button is clicked
    And custom order red yellow blue green white black is entered in the Entries field
    And the Add button is clicked
    And OK is clicked to close Options
    When data is entered
    Then the Sort dialog pops up
    When an item is selected in the Sort first by list with Ascending
    Then data is sorted by the selected item ascending in alphabet order
    When Undo and Redo are performed several times
    Then they work correctly
    When the original data is copied to another sheet
    And an item is selected in the Sort by list with Ascending
    Then data is sorted by the selected item ascending in custom order
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost
