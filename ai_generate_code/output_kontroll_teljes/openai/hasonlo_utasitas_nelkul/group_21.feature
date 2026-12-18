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

Feature: Sorting Options in Spreadsheet Application

  Background:
    Given Launch application then create a sc document.

  Scenario: Sort columns with Left to Right option
    When Input some data in one row
    And Sort dialog pops up
    And In Options, Select Left to right (sort columns), and check range contains row labels
    Then Verify data is sorted by the selected item ascending from left to right
    And Undo * Redo for several times
    And Save and close document
    And Reopen document
    Then Sort is not lost

  Scenario: Custom sort order predefined in preferences
    When Input some data red yellow blue green white black in cells
    And Select the cell range
    And Click Tools -> Options -> OpenOffice.org Spreadsheet -> Sort Lists
    And Click Copy button
    Then The color list is copied to Lists field
    And Click OK to close Preferences
    And Sort dialog pops up
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending in alphabet order
    And Undo * Redo for several times
    And Copy original data to another sheet
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending in custom order
    And Undo * Redo for several times
    And Save and close document
    And Reopen document
    Then Verify data sort is not lost

  Scenario: Case sensitive sorting
    When In one column, Input some words with upper-case and lower-case letters
    And Sort dialog pops up
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and case sensitively
    And Undo * Redo for several times
    And Save and close document
    And Reopen document
    Then Verify data sort is not lost

  Scenario: Multiple settings for sorting data
    When Input some data then click Data -> Sort in main menu
    And Sort dialog pops up
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending
    And Undo * Redo for several times
    And Save and close document
    And Reopen document
    Then Sort is not lost

  Scenario: Range contains column labels
    When Input some data then click Data -> Sort in main menu
    And Sort dialog pops up
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending
    And Undo * Redo for several times
    And Copy the same data into another sheet
    And Select the same item in 'Sort by' list with step3 and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending
    And Undo * Redo for several times
    And Save and close document
    And Reopen document
    Then Sort is not lost

  Scenario: Sorting options with language settings
    When Input some data including Chinese character data
    And Sort dialog pops up
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and in Pinyin order
    And Undo * Redo for several times
    And Save and close document
    And Reopen document
    Then Verify data sort is not lost

  Scenario: Include formats in sorting
    When Input some data including format with different Currency settings
    And Sort dialog pops up
    And Select Units in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and include its format
    And Undo * Redo for several times
    And Copy the original data to another sheet
    And Select Units in 'Sort first by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and without its format
    And Undo * Redo for several times
    And Save and close document
    And Reopen document
    Then Verify data sort is not lost

  Scenario: Supporting 1024 columns sort options with multiple settings
    When Input some data then click Data -> Sort in main menu
    And Sort dialog pops up
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending
    And Undo * Redo for several times
    And Save and close document
    And Reopen document
    Then Sort is not lost

  Scenario: Custom sort order new list
    When Click Tools -> Options -> OpenOffice Calc -> Sort Lists
    And Click New button
    And Input custom order in Entries field as 'red yellow blue green white black' and click Add button
    Then Click OK to close Options
    And Sort dialog pops up
    And Select an item in 'Sort first by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending in alphabet order
    And Undo * Redo for several times
    And Copy original data to another sheet
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending in custom order
    And Undo * Redo for several times
    And Save and close document
    And Reopen document
    Then Verify data sort is not lost
