# Csoport: 21
# Feltetel: hasonlo_utasitassal_r3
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

Scenario: Sort columns left to right with row labels
  Given a spreadsheet document is created
  And data is entered in one row
  When the sort dialog is opened
  And Left to right (sort columns) is selected in Options
  And range contains row labels is checked
  Then data is sorted by the selected item ascending from left to right
  When Undo and Redo are performed several times
  Then they work correctly
  When the document is saved and closed
  And the document is reopened
  Then the sort is not lost

Scenario: Custom sort order copied from preferences
  Given a spreadsheet document is created with data
  And the color list is copied to the Lists field in Sort Lists preferences
  When the sort dialog is opened
  And an item is selected in Sort by list with Ascending
  Then data is sorted by the selected item ascending in alphabet order
  When Undo and Redo are performed several times
  Then they work correctly
  When original data is copied to another sheet
  And the sort dialog is opened
  And an item is selected in Sort by list with Ascending
  Then data is sorted by the selected item ascending in custom order
  When Undo and Redo are performed several times
  Then they work correctly
  When the document is saved and closed
  And the document is reopened
  Then the data sort is not lost

Scenario: Case sensitive sort
  Given a spreadsheet document is created
  And words with upper-case and lower-case first letters are entered in one column
  When the sort dialog is opened
  And an item is selected in Sort by list with Ascending
  Then data is sorted by the selected item ascending and case sensitively
  When Undo and Redo are performed several times
  Then they work correctly
  When the document is saved and closed
  And the document is reopened
  Then the data sort is not lost

Scenario: Multiple sort settings with 1M rows
  Given a spreadsheet document is created
  And data is entered
  When Data-Sort is clicked in the main menu
  Then the sort dialog pops up
  When an item is selected in Sort by list with Ascending
  Then data is sorted by the selected item ascending
  When Undo and Redo are performed several times
  Then they work correctly
  When the document is saved and closed
  And the document is reopened
  Then the sort is not lost

Scenario: Sort options with range contains column labels
  Given a spreadsheet document is created
  And data is entered
  When Data-Sort is clicked in the main menu
  Then the sort dialog pops up
  When an item is selected in Sort by list with Ascending
  Then data is sorted by the selected item ascending
  When Undo and Redo are performed several times
  Then they work correctly
  When the same data is copied into another sheet
  And the same item is selected in Sort by list with Ascending
  Then data is sorted by the selected item ascending
  When Undo and Redo are performed several times
  Then they work correctly
  When the document is saved and closed
  And the document is reopened
  Then the sort is not lost

Scenario: Sort options with language
  Given a spreadsheet document is created
  And Chinese character data is entered
  When the sort dialog is opened
  And an item is selected in Sort by list with Ascending
  Then data is sorted by the selected item ascending and in Pinyin order
  When Undo and Redo are performed several times
  Then they work correctly
  When the document is saved and closed
  And the document is reopened
  Then the data sort is not lost

Scenario: Sort options include formats
  Given a spreadsheet document is created
  And data including different Currency settings is entered
  When the sort dialog is opened
  And Units is selected in Sort by list with Ascending
  Then data is sorted by the selected item ascending and includes its format
  When Undo and Redo are performed several times
  Then they work correctly
  When the original data is copied to another sheet
  And Units is selected in Sort first by list with Ascending
  Then data is sorted by the selected item ascending and without its format
  When Undo and Redo are performed several times
  Then they work correctly
  When the document is saved and closed
  And the document is reopened
  Then the data sort is not lost

Scenario: Support 1024 columns sort with multiple settings
  Given a spreadsheet document is created
  And data is entered
  When Data-Sort is clicked in the main menu
  Then the sort dialog pops up
  When an item is selected in Sort by list with Ascending
  Then data is sorted by the selected item ascending
  When Undo and Redo are performed several times
  Then they work correctly
  When the document is saved and closed
  And the document is reopened
  Then the sort is not lost

Scenario: Custom sort order new list in preferences
  Given a spreadsheet document is created
  And a new custom order is added in Sort Lists preferences
  When the sort dialog is opened
  And an item is selected in Sort first by list with Ascending
  Then data is sorted by the selected item ascending in alphabet order
  When Undo and Redo are performed several times
  Then they work correctly
  When original data is copied to another sheet
  And an item is selected in Sort by list with Ascending
  Then data is sorted by the selected item ascending in custom order
  When Undo and Redo are performed several times
  Then they work correctly
  When the document is saved and closed
  And the document is reopened
  Then the data sort is not lost
