# Csoport: 102
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html

Feature: Sort options and sort results persistence

  Background:
    Given the application is launched
    And a new spreadsheet document is created

  Scenario: Copy sort results to another location
    Given some data is entered into the document
    When the user opens the Sort dialog
    And selects an item in the Sort by list and chooses Ascending
    Then the data is sorted by the selected item ascending and case sensitively
    When the user performs Undo and Redo several times
    Then the operations work correctly
    When focus is moved to another sheet and a cell range is selected
    Then a named range is created
    When focus is set back to the original data
    And the user opens the Sort dialog
    And selects an item in the Sort by list and chooses Ascending
    Then the data is sorted by the selected item ascending and case sensitively
    When the user performs Undo and Redo several times
    Then the operations work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost

  Scenario: Multiple sort with overlapping data
    Given some data is entered into the document
    When focus is set in this data range and the Sort dialog is opened
    And an item in the Sort by list is selected and Ascending is chosen
    Then the data is sorted according to the setting
    When the user performs Undo and Redo several times
    Then the operations work correctly
    When another data is entered into the same sheet
    And focus is set in the second data range and the Sort dialog is opened
    And an item in the Sort by list is selected and Ascending is chosen
    Then the data is sorted according to the setting
    When the document is saved and closed
    And the document is reopened
    Then the sort is not lost

  Scenario: Multiple sort with non-overlapping data
    Given some data is entered into the document
    When focus is set in this data range and the Sort dialog is opened
    And an item in the Sort by list is selected and Ascending is chosen
    Then the data is sorted according to the setting
    When the user performs Undo and Redo several times
    Then the operations work correctly
    When another data is entered into the same sheet
    And focus is set in the second data range and the Sort dialog is opened
    And an item in the Sort by list is selected and Ascending is chosen
    Then the data is sorted according to the setting
    When the user performs Undo and Redo several times
    Then the operations work correctly
    When the Sort dialog is opened and its settings are checked
    Then the latter created sort parameter overwrites the prior sort parameter
    When the document is saved and closed
    And the document is reopened
    Then the sort result and parameter are not lost
