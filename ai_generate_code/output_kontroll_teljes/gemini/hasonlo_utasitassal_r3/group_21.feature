# Csoport: 21
# Feltetel: hasonlo_utasitassal_r3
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
    Given I launch the application
    And I create a new spreadsheet document

  Scenario Outline: Standard Sorting and Persistence
    Given I input data into the spreadsheet
    When I open the Sort dialog
    And I select "<SortOption>" for the sort criteria
    Then the data is sorted "<SortingResult>"
    And I perform multiple Undo and Redo operations
    And the application works correctly
    When I save and close the document
    And I reopen the document
    Then the sort state is maintained

    Examples:
      | ScenarioID | SortOption | SortingResult |
      | AOOTest-344 | Left to right (sort columns) | ascending from left to right |
      | AOOTest-336 | Sort by Ascending | ascending |
      | AOOTest-340 | Sort by Ascending (Case Sensitive) | ascending and case sensitively |
      | AOOTest-346 | Sort by Ascending (Chinese) | ascending and in Pinyin order |
      | AOOTest-351 | Sort by Ascending (1024 Columns) | ascending |

  Scenario: Sort with Column Labels and Range
    Given I input data into the spreadsheet
    When I open the Sort dialog
    And I select "Ascending" for the sort
    Then the data is sorted ascending
    And I perform multiple Undo and Redo operations
    When I copy the data to another sheet
    And I select the same sort criteria
    Then the data is sorted ascending
    And I perform multiple Undo and Redo operations
    When I save and close the document
    And I reopen the document
    Then the sort state is maintained

  Scenario: Sort with Format Inclusion
    Given I input data including currency formatting
    When I open the Sort dialog
    And I select "Units" and "Ascending" including format
    Then the data is sorted ascending including format
    And I perform multiple Undo and Redo operations
    When I copy the data to another sheet
    And I select "Units" and "Ascending" excluding format
    Then the data is sorted ascending without its format
    And I perform multiple Undo and Redo operations
    When I save and close the document
    And I reopen the document
    Then the sort state is maintained

  Scenario Outline: Custom Sort Order from Preferences
    Given I configure custom sort lists in preferences via "<Method>"
    And I input data into the spreadsheet
    When I open the Sort dialog
    And I select "Ascending" for the initial sort
    Then the data is sorted in alphabet order
    And I perform multiple Undo and Redo operations
    When I copy data to another sheet
    And I select "Ascending" for the custom order sort
    Then the data is sorted in custom order
    And I perform multiple Undo and Redo operations
    When I save and close the document
    And I reopen the document
    Then the sort state is maintained

    Examples:
      | Method |
      | Copy list from existing |
      | Create new custom list |
