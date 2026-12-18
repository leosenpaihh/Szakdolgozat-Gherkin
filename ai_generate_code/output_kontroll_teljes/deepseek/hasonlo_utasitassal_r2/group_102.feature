# Csoport: 102
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html

Feature: Sort Options

  Scenario: Copy sort results when focus moves to another sheet
    Given the application is launched and a spreadsheet document is created
    And some data is entered into the document
    When the Data-Sort option is selected
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen
    Then the data is sorted by the selected item ascending and case sensitively
    When Undo and Redo are performed several times
    Then they work correctly
    When focus is moved to another sheet and a cell range is selected
    Then a named range is created
    When focus is set back to the original data
    And an item is selected in the Sort by list and Ascending is chosen
    Then the data is sorted by the selected item ascending and case sensitively
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost

  Scenario: Multiple sort with overlapping data
    Given the application is launched and a spreadsheet document is created
    And some data is entered into the document
    When focus is set in the data range and Data-Sort is clicked
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen
    Then the data is sorted according to the setting
    When Undo and Redo are performed several times
    Then they work correctly
    When another data set is entered into the same sheet
    And focus is set in data2 and Data-Sort is clicked
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen
    Then the data is sorted according to the setting
    When the document is saved and closed
    And the document is reopened
    Then the sort is not lost

  Scenario: Multiple sort with non-overlapping data
    Given the application is launched and a spreadsheet document is created
    And some data is entered into the document
    When focus is set in the data range and Data-Sort is clicked
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen
    Then the data is sorted according to the setting
    When Undo and Redo are performed several times
    Then they work correctly
    When another data set is entered into the same sheet
    And focus is set in data2 and Data-Sort is clicked
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen
    Then the data is sorted according to the setting
    When Undo and Redo are performed several times
    Then they work correctly
    When the Sort dialog is opened and its setting is checked
    Then the latter created sort parameter overwrites the prior sort parameter
    When the document is saved and closed
    And the document is reopened
    Then the sort result and parameter are not lost
