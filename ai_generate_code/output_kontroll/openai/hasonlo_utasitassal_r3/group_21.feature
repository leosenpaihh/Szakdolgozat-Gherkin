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

Feature: Sort Options Functionality in Spreadsheet

  Background:
    Given the application is launched
    And a spreadsheet document is created

  Scenario Outline: Verify sorting functionality
    Given some data is inputted to the spreadsheet
    When sort dialog pops up
    And the item "<sortBy>" is selected in the 'Sort by' list and sorted "<order>"
    Then data is verified to be sorted by the selected item "<expectedResult>"
    And undo and redo functionality is verified
    And the document is saved and closed
    And the document is reopened
    Then verify data sort is "<sortIsNotLost>"

  Examples:
    | sortBy               | order      | expectedResult                                         | sortIsNotLost |
    | left to right        | ascending  | sorted ascending from left to right                     | not lost       |
    | color                | ascending  | sorted ascending in alphabetical order                  | not lost       |
    | case sensitive       | ascending  | sorted ascending and case sensitively                   | not lost       |
    | first column         | ascending  | sorted ascending                                        | not lost       |
    | same column          | ascending  | sorted ascending                                        | not lost       |
    | Pinyin               | ascending  | sorted ascending in Pinyin order                        | not lost       |
    | Units                | ascending  | sorted ascending and including its format               | not lost       |

  Scenario: Create and copy custom sort order
    Given the sort lists preferences dialog is opened
    When the new button is clicked
    And a custom order "red yellow blue green white black" is added
    Then close the options dialog

  Scenario: Verify custom sort order functionality
    Given some data is inputted to the spreadsheet
    When sort dialog pops up
    And the item "Sort by" is selected in ascending order
    Then data is verified to be sorted by the selected item in custom order
    And undo and redo functionality is verified
    And the document is saved and closed
    And the document is reopened
    Then verify data sort is not lost
