# Csoport: 102
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html

Feature: Spreadsheet Sorting Functionality

  Background:
    Given I have launched the application
    And I have created a new spreadsheet document

  Scenario Outline: Verify sorting operations and persistence
    Given I input data into the document
    When I trigger the sort dialog for the data range
    And I select <sort_item> and choose 'Ascending'
    Then the data is sorted by the selected item ascending
    And undo and redo operations work correctly
    And I save and close the document
    And I reopen the document
    Then the sort results and settings are preserved

    Examples:
      | sort_item |
      | Column A  |
      | Column B  |

  Scenario: Verify multiple sort ranges with overlap
    Given I input data into the document
    And I input another data range into the same sheet
    When I trigger the sort dialog for the first data range
    And I select an item and sort ascending
    And I undo and redo operations
    And I trigger the sort dialog for the second data range
    And I select an item and sort ascending
    Then the data is sorted according to the settings
    And I save, close, and reopen the document
    Then the sort settings are not lost

  Scenario: Verify multiple sort ranges without overlap
    Given I input data into the document
    And I input another data range into the same sheet
    When I trigger the sort dialog for the first data range
    And I select an item and sort ascending
    And I trigger the sort dialog for the second data range
    And I select an item and sort ascending
    Then undo and redo operations work correctly for both ranges
    And the latter sort parameters overwrite the prior sort parameters
    And I save, close, and reopen the document
    Then the sort results and parameters are not lost
