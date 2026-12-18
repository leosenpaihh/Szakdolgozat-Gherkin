# Cluster: 102
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Sort Options in Spreadsheet Documents

  Background:
    Given the application is launched
    And a new spreadsheet document is created

  Scenario: Copy sort results to another location while sorting
    Given some data is entered into the document
    When the user selects an item in the Sort by list and chooses Ascending
    Then the data is sorted by the selected item in ascending order case sensitively
    When the user performs Undo and Redo several times
    Then the operations work correctly
    When the focus is moved to another sheet and a cell range is selected
    Then a named range is created
    When the focus is set back to the original data
    And the user selects an item in the Sort by list and chooses Ascending
    Then the data is sorted by the selected item in ascending order case sensitively
    When the user performs Undo and Redo several times
    Then the operations work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost

  Scenario: Sort multiple data ranges with overlap
    Given some data is entered into the document
    When the focus is set in this data range and Data > Sort is clicked
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen
    Then the data is sorted according to the setting
    When the user performs Undo and Redo several times
    Then the operations work correctly
    When another data set is entered into the same sheet
    And the focus is set in data2 and Data > Sort is clicked
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen
    Then the data is sorted according to the setting
    When the document is saved and closed
    And the document is reopened
    Then the sort is not lost

  Scenario: Sort multiple data ranges without overlap
    Given some data is entered into the document
    When the focus is set in this data range and Data > Sort is clicked
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen
    Then the data is sorted according to the setting
    When the user performs Undo and Redo several times
    Then the operations work correctly
    When another data set is entered into the same sheet
    And the focus is set in data2 and Data > Sort is clicked
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen
    Then the data is sorted according to the setting
    When the user performs Undo and Redo several times
    Then the operations work correctly
    When the Sort dialog is opened and its settings are checked
    Then the latter created sort parameter overwrites the prior sort parameter
    When the document is saved and closed
    And the document is reopened
    Then the sort result and parameter are not lost