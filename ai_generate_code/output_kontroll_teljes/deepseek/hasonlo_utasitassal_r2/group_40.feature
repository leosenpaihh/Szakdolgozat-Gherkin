# Csoport: 40
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html

Feature: Sort Criteria

  Background:
    Given the application is launched and a spreadsheet document is created

  Scenario: Sort by first criterion
    When some data is entered and Data->Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the 'Sort by' list, 'Ascending' is chosen, and OK is clicked
    Then the data is verified as sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened, the data selected, and Data->Sort clicked again
    When another item is selected in the 'Sort by' list, 'Descending' is chosen, and OK is clicked
    Then the data is verified as sorted by the selected item descending

  Scenario: Sort by second criterion
    When some data is entered and Data->Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the 'Sort by' list, 'Ascending' is chosen, and OK is clicked
    Then the data is verified as sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened, the data selected, and Data->Sort clicked again
    When another item is selected in the 'Then by' list, 'Descending' is chosen, and OK is clicked
    Then the data is verified as sorted first by the selected item ascending and second by the selected item descending

  Scenario: Sort by third criterion
    When some data is entered and Data->Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the 'Sort by' list, 'Ascending' is chosen, and OK is clicked
    Then the data is verified as sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened, the data selected, and Data->Sort clicked again
    When another item is selected in the 'Then by' list, 'Descending' is chosen, and OK is clicked
    Then the data is verified as sorted first by the selected item ascending and then by the selected item descending
    When Data->Sort is clicked again
    Then the data is verified as sorted first by the selected item ascending, then by the selected item descending, and then by another selected item descending
    When Undo and Redo are performed
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is verified as not lost

  Scenario: Sort first by on 1M rows
    When some data is entered and Data->Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the 'Sort by' list, 'Ascending' is chosen, and OK is clicked
    Then the data is verified as sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened, the data selected, and Data->Sort clicked again
    When another item is selected in the 'Sort by' list, 'Descending' is chosen, and OK is clicked
    Then the data is verified as sorted by the selected item descending

  Scenario: Support 1024 columns sort by first criterion
    When some data is entered and Data->Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the 'Sort by' list, 'Ascending' is chosen, and OK is clicked
    Then the data is verified as sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened, the data selected, and Data->Sort clicked again
    When another item is selected in the 'Sort by' list, 'Descending' is chosen, and OK is clicked
    Then the data is verified as sorted by the selected item descending
