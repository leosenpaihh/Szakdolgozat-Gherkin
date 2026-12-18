# Csoport: 102
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html

Feature: Spreadsheet Data Sorting

  Background:
    Given I launch the application
    And I create a spreadsheet document

  Scenario Outline: Sort data and verify persistence
    Given I input data into the document
    When I open the Sort dialog
    And I select <sort_item> and choose 'Ascending'
    Then the data is sorted by the selected item ascending
    And undo and redo operations work correctly
    And I save and close the document
    And I reopen the document
    Then the data sort is not lost

    Examples:
      | sort_item |
      | 'Sort by' |

  Scenario: Sort data with overlapping ranges
    Given I input data into the document
    And I set focus in the data range
    When I open the Sort dialog
    And I select an item in 'Sort by' list and choose 'Ascending'
    Then the data is sorted according to the setting
    And undo and redo operations work correctly
    When I input another data into the same sheet
    And I set focus in the new data range
    And I open the Sort dialog
    And I select an item in 'Sort by' list and choose 'Ascending'
    Then the data is sorted according to the setting
    And I save and close the document
    And I reopen the document
    Then the sort is not lost

  Scenario: Multiple sort operations without data overlap
    Given I input data into the document
    And I set focus in the data range
    When I open the Sort dialog
    And I select an item in 'Sort by' list and choose 'Ascending'
    Then the data is sorted according to the setting
    And undo and redo operations work correctly
    When I input another data into the same sheet
    And I set focus in the new data range
    And I open the Sort dialog
    And I select an item in 'Sort by' list and choose 'Ascending'
    Then the data is sorted according to the setting
    And undo and redo operations work correctly
    When I open the Sort dialog
    Then the latter created sort parameter overwrites the prior sort parameter
    And I save and close the document
    And I reopen the document
    Then the sort result and parameter are not lost
