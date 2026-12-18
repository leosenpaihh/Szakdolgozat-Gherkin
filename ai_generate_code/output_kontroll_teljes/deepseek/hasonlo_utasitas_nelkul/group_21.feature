# Csoport: 21
# Feltetel: hasonlo_utasitas_nelkul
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

Scenario: AOOTest-344 Sort Options Direction Sort columns
  Given Launch application then create a sc document
  When Input some data in one row, for example,
  Then Sort dialog pops up
  When In Options, Select Left to right(sort columns), and check range contains row labels
  Then Verify data is sorted by the selected item ascending from left to right
  When Undo * Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Sort is not lost

Scenario: AOOTest-342 Sort Options Custom sort order Predefined in preferences Copy list from
  Given 1.Create a sc and input data into cells, for example, red yellow blue green white black 2.Select the cell range. 3.Click Tools-)Options-)OpenOffice.org Spreadsheet-)Sort Lists. 4.Click Copy button. 5.The color list is copied to Lists field. 6.Click OK to close Preferences.
  When Launch application then create a sc document
  Then Expected Result
  When Input some data
  Then Sort dialog pops up
  When Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending in alphabet order
  When Undo * Redo for several times
  Then Work correctly
  When Copy original data to another sheet
  And Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending in custom order
  When Undo * Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Verify data sort is not lost

Scenario: AOOTest-340 Sort Options Case sensitive
  Given Launch application then create a sc document
  When In one column ,Input some words which the first letter is upper-case and lower-case
  Then Sort dialog pops up
  When Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending and case sensitively
  When Undo * Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Verify data sort is not lost

Scenario: AOOTest-336 1M Rows Sort Options Multiple settings
  Given Launch application then create a sc document
  When Input some data then click Data-)Sort in main menu
  Then Sort dialog pops up
  When Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending
  When Undo * Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Sort is not lost

Scenario: AOOTest-349 Sort Options Range contains column labels
  Given Launch application then create a sc document
  When Input some data then click Data-)Sort in main menu
  Then Sort dialog pops up
  When Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending
  When Undo * Redo for several times
  Then Work correctly
  When Copy the same data into another sheet
  And Select the same item in 'Sort by' list with step3 and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending
  When Undo * Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Sort is not lost

Scenario: AOOTest-346 Sort Options Language
  Given Launch application then create a sc document
  When Input some data, for example, input some Chinese character data
  Then Sort dialog pops up
  When Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending and in Pinyin order
  When Undo * Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Verify data sort is not lost

Scenario: AOOTest-345 Sort Options Include formats
  Given Launch application then create a sc document
  When Input some data including format, for example, data with different Currency setting
  Then Sort dialog pops up
  When Select Units in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending and include its format
  When Undo * Redo for several times
  Then Work correctly
  When Copy the original data to another sheet
  And Select Units in 'Sort first by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending and without its format
  When Undo * Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Verify data sort is not lost

Scenario: AOOTest-351 Support 1024ColumnsSort Options Multiple settings
  Given Launch application then create a sc document
  When Input some data then click Data-)Sort in main menu
  Then Sort dialog pops up
  When Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending
  When Undo * Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Sort is not lost

Scenario: AOOTest-343 Sort Options Custom sort order Predefined in preferences New list
  Given 1.Click Tools-)Options-)OpenOffice Calc-)Sort Lists. 2.Click New button. 3.Input custom order in Entries field, for example, 'red yellow blue green  white black', then click Add button. 4.Click OK to close Options.
  When Launch Applications then create a sc document
  Then Expected Result
  When Input some data
  Then Sort dialog pops up
  When Select an item in 'Sort first by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending in alphabet order
  When Undo * Redo for several times
  Then Work correctly
  When Copy original data to another sheet
  And Select an item in 'Sort by' list and choose 'Ascending'
  Then Verify data is sorted by the selected item ascending in custom order
  When Undo * Redo for several times
  Then Work correctly
  When Save and close document
  And Reopen document
  Then Verify data sort is not lost
