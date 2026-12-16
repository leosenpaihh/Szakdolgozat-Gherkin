# Cluster: 21
# AI: DEEPSEEK
# Tesztesetek száma: 9

Feature: Sort Options in Spreadsheet

  Background:
    Given Launch application then create a sc document

  Scenario: Sort columns direction
    Given Input some data in one row
    When In Options, Select Left to right(sort columns), and check range contains row labels
    Then Verify data is sorted by the selected item ascending from left to right
    And Undo * Redo for several times
    And Work correctly
    When Save and close document
    And Reopen document
    Then Sort is not lost

  Scenario: Custom sort order - Copy list from preferences
    Given Input some data into cells, for example, red yellow blue green white black
    When Select the cell range
    And Click Tools-)Options-)OpenOffice.org Spreadsheet-)Sort Lists
    And Click Copy button
    And The color list is copied to Lists field
    And Click OK to close Preferences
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

  Scenario: Case sensitive sort
    Given In one column, Input some words which the first letter is upper-case and lower-case
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and case sensitively
    When Undo * Redo for several times
    Then Work correctly
    When Save and close document
    And Reopen document
    Then Verify data sort is not lost

  Scenario: Sort options with multiple settings
    Given Input some data then click Data-)Sort in main menu
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending
    When Undo * Redo for several times
    Then Work correctly
    When Save and close document
    And Reopen document
    Then Sort is not lost

  Scenario: Range contains column labels
    Given Input some data then click Data-)Sort in main menu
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

  Scenario: Sort by language
    Given Input some data, for example, input some Chinese character data
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and in Pinyin order
    When Undo * Redo for several times
    Then Work correctly
    When Save and close document
    And Reopen document
    Then Verify data sort is not lost

  Scenario: Include formats in sort
    Given Input some data including format, for example, data with different Currency setting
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

  Scenario: Support 1024 columns sort with multiple settings
    Given Input some data then click Data-)Sort in main menu
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending
    When Undo * Redo for several times
    Then Work correctly
    When Save and close document
    And Reopen document
    Then Sort is not lost

  Scenario: Custom sort order - New list in preferences
    Given Click Tools-)Options-)OpenOffice Calc-)Sort Lists
    And Click New button
    And Input custom order in Entries field, for example, 'red yellow blue green white black', then click Add button
    And Click OK to close Options
    And Input some data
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