# Csoport: 21
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-344_Sort_Options_Direction_Sort_columns.html
# Teszt: AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html
# Teszt: AOOTest-340_Sort_Options_Case_sensitive.html
# Teszt: AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html
# Teszt: AOOTest-349_Sort_Options_Range_contains_column_labels.html
# Teszt: AOOTest-346_Sort_Options_Language.html
# Teszt: AOOTest-345_Sort_Options_Include_formats.html
# Teszt: AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html
# Teszt: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html

Feature: Spreadsheet Sort Options

  Background:
    Given a new spreadsheet document is created

  Scenario Outline: Sort functionality verification
    Given data is entered into the document
    When the user opens the Sort dialog
    And the user performs sort operation with "<sort_criteria>"
    Then the data should be sorted "<expected_behavior>"
    And undo and redo operations work correctly
    And the document is saved and closed
    And upon reopening the document the sort state is preserved

    Examples:
      | sort_criteria | expected_behavior |
      | Left to right sort columns | by selected item ascending left to right |
      | Ascending order | by selected item ascending in alphabet order |
      | Case sensitive ascending | by selected item ascending case sensitively |
      | Multiple settings ascending | by selected item ascending |
      | Range contains column labels | by selected item ascending |
      | Language specific Pinyin | by selected item ascending in Pinyin order |
      | Include format ascending | by selected item ascending including format |
      | 1024 Columns sort | by selected item ascending |

  Scenario: Custom sort order with predefined list
    Given a custom color list is defined in preferences
    And data is entered into the document
    When the user opens the Sort dialog
    And the user sorts by "Ascending"
    Then the data is sorted in alphabet order
    And the user copies the data to another sheet
    And the user sorts by "Ascending" using the custom color list
    Then the data is sorted in custom order
    And undo and redo operations work correctly
    And the document is saved, closed, and reopened with sort preserved

  Scenario: Custom sort order with new list
    Given a new custom order list is defined in preferences
    And data is entered into the document
    When the user opens the Sort dialog
    And the user sorts by "Ascending"
    Then the data is sorted in alphabet order
    And the user copies the data to another sheet
    And the user sorts by "Ascending" using the custom order
    Then the data is sorted in custom order
    And undo and redo operations work correctly
    And the document is saved, closed, and reopened with sort preserved
