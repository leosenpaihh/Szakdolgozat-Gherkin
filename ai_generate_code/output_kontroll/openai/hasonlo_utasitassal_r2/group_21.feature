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

Feature: Sort Options Functionality in Spreadsheet Application

  Background:
    Given Launch application then create a spreadsheet document

  Scenario Outline: Verify sort options functionality
    When Input some data
    And Sort dialog pops up
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending
    And Undo * Redo for several times
    And Save and close document
    And Reopen document
    Then Sort is not lost

  Examples:
    | Scenario ID                                            |
    | AOOTest-344_Sort_Options_Direction_Sort_columns.html  |
    | AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html |
    | AOOTest-340_Sort_Options_Case_sensitive.html          |
    | AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html |
    | AOOTest-349_Sort_Options_Range_contains_column_labels.html |
    | AOOTest-346_Sort_Options_Language.html                |
    | AOOTest-345_Sort_Options_Include_formats.html         |
    | AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html |
    | AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html |
