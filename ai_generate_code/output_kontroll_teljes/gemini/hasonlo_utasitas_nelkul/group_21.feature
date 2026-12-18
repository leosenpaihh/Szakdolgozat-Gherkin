# Csoport: 21
# Feltetel: hasonlo_utasitas_nelkul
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

  Scenario: AOOTest-344 Sort Options Direction Sort columns
    When I input data into a row
    And I open the sort dialog
    And I select Left to right sort columns in Options
    And I check range contains row labels
    Then the data is sorted by the selected item ascending from left to right
    When I perform undo and redo operations several times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the sort is not lost

  Scenario: AOOTest-342 Sort Options Custom sort order Predefined in preferences Copy list from
    Given I input data into cells
    And I select the cell range
    And I navigate to Tools Options OpenOffice.org Spreadsheet Sort Lists
    And I copy the color list to the Lists field
    And I click OK to close Preferences
    When I open the sort dialog
    And I select an item in Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending in alphabet order
    When I perform undo and redo operations several times
    Then the operations work correctly
    And I copy original data to another sheet
    When I select an item in Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending in custom order
    When I perform undo and redo operations several times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the data sort is not lost

  Scenario: AOOTest-340 Sort Options Case sensitive
    When I input words with upper and lower case in a column
    And I open the sort dialog
    And I select an item in Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending and case sensitively
    When I perform undo and redo operations several times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the data sort is not lost

  Scenario: AOOTest-336 1M Rows Sort Options Multiple settings
    When I input data
    And I click Data Sort in the main menu
    And I select an item in Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending
    When I perform undo and redo operations several times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the sort is not lost

  Scenario: AOOTest-349 Sort Options Range contains column labels
    When I input data
    And I click Data Sort in the main menu
    And I select an item in Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending
    When I perform undo and redo operations several times
    Then the operations work correctly
    And I copy the same data into another sheet
    When I select the same item in Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending
    When I perform undo and redo operations several times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the sort is not lost

  Scenario: AOOTest-346 Sort Options Language
    When I input Chinese character data
    And I open the sort dialog
    And I select an item in Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending and in Pinyin order
    When I perform undo and redo operations several times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the data sort is not lost

  Scenario: AOOTest-345 Sort Options Include formats
    When I input data with different Currency settings
    And I open the sort dialog
    And I select Units in Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending and includes its format
    When I perform undo and redo operations several times
    Then the operations work correctly
    And I copy the original data to another sheet
    When I select Units in Sort first by list and choose Ascending
    Then the data is sorted by the selected item ascending and without its format
    When I perform undo and redo operations several times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the data sort is not lost

  Scenario: AOOTest-351 Support 1024ColumnsSort Options Multiple settings
    When I input data
    And I click Data Sort in the main menu
    And I select an item in Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending
    When I perform undo and redo operations several times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the sort is not lost

  Scenario: AOOTest-343 Sort Options Custom sort order Predefined in preferences New list
    Given I navigate to Tools Options OpenOffice Calc Sort Lists
    And I create a new list with custom order red yellow blue green white black
    And I click OK to close Options
    When I input data
    And I open the sort dialog
    And I select an item in Sort first by list and choose Ascending
    Then the data is sorted by the selected item ascending in alphabet order
    When I perform undo and redo operations several times
    Then the operations work correctly
    And I copy original data to another sheet
    When I select an item in Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending in custom order
    When I perform undo and redo operations several times
    Then the operations work correctly
    When I save and close the document
    And I reopen the document
    Then the data sort is not lost
