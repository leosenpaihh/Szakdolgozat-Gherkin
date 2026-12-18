# Csoport: 21
# Feltetel: hasonlo_utasitassal_r3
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
    Given Launch application then create a sc document.
  
  Scenario Outline: Verify sorting functionality
    When Input some data in one row, for example,
    And Sort dialog pops up.
    And In Options, Select <sortDirection> and check range contains row labels
    Then Verify data is sorted by the selected item ascending from left to right.
    And Undo * Redo for several times.
    And Save and close document.
    And Reopen document.
    Then Sort is not lost.

  Examples: 
    | sortDirection                             |
    | Left to right(sort columns)                  |
    | Ascending in custom order                 |
    | Ascending                                 |
    | Ascending and case sensitively            |
    | Ascending and in Pinyin order             |
    | Ascending including format                  |
  
  Scenario Outline: Test sorting with predefined lists
    Given Launch application then create a sc document.
    When Input some data into cells, for example, red yellow blue green white black
    And Select the cell range.
    And Click Tools-)Options-)OpenOffice.org Spreadsheet-)Sort Lists.
    And Click Copy button.
    Then The color list is copied to Lists field.
    And Click OK to close Preferences.
    And Select an item in 'Sort by' list and choose 'Ascending'.
    Then Verify data is sorted by the selected item ascending in alphabet order.
    And Undo * Redo for several times.
    And Copy original data to another sheet.
    And Select an item in 'Sort by' list and choose 'Ascending'.
    Then Verify data is sorted by the selected item ascending in custom order.
    And Undo * Redo for several times.
    And Save and close document.
    And Reopen document.
    Then Verify data sort is not lost. 

  Scenario Outline: Test creating custom sort order
    Given Launch application then create a sc document.
    When Click Tools-)Options-)OpenOffice Calc-)Sort Lists.
    And Click New button.
    And Input custom order in Entries field, for example, 'red yellow blue green white black', then click Add button.
    And Click OK to close Options.
  
  Examples:
    |                                             |
    |                                             |
    |                                             |
