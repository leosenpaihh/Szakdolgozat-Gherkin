# Csoport: 21
# Feltetel: hasonlo_utasitassal_r2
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

Feature: Sort Options Functionality

  Background: 
    Given Launch application then create a sc document.

  Scenario Outline: Sorting data functionality
    When Input some data in <data_input>
    And Click Data-)Sort in main menu
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending <expected_result>
    And Undo * Redo for several times
    Then Work correctly
    And Save and close document
    And Reopen document
    Then Sort is not lost

  Examples:
    | data_input                                                 | expected_result                            |
    | one row example                                           |                                              |
    | red yellow blue green white black                         | in alphabet order                         |
    | upper-case and lower-case words                           | case sensitively                           |
    | additional data                                           |                                              |
    | data including formats                                     |                                              |
    | input some Chinese character data                         | in Pinyin order                           |
    | data without format                                       |                                              |

  Scenario: Custom sort order predefined in preferences
    Given Launch application then create a sc document
    When Select the cell range
    And Click Tools-)Options-)OpenOffice.org Spreadsheet-)Sort Lists
    And Click Copy button
    Then The color list is copied to Lists field
    And Click OK to close Preferences

  Scenario: New custom sort order
    Given Launch application then create a sc document
    When Click Tools-)Options-)OpenOffice Calc-)Sort Lists
    And Click New button
    And Input custom order in Entries field, for example, 'red yellow blue green white black'
    And Click Add button
    And Click OK to close Options
