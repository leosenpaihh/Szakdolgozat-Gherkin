# Csoport: 40
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html

Feature: Sort Criteria

  Scenario: Sort by first criteria
    Given the application is launched and a sc document is created
    When some data is input and Data->Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen and OK is clicked
    Then the data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened and the data is selected and Data->Sort is clicked again
    And another item is changed in the Sort by list and Descending is chosen and OK is clicked
    Then the data is sorted by the selected item descending

  Scenario: Sort by second criteria
    Given the application is launched and a sc document is created
    When some data is input and Data->Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen and OK is clicked
    Then the data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened and the data is selected and Data->Sort is clicked again
    And another item is selected in the Then by list and Descending is chosen and OK is clicked
    Then the data is sorted first by the selected item in step 3 ascending then sorted second by the selected item in step 7 descending

  Scenario: Sort by third criteria
    Given the application is launched and a sc document is created
    When some data is input and Data->Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen and OK is clicked
    Then the data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened and the data is selected and Data->Sort is clicked again
    And another item is changed in the Then by list and Descending is chosen and OK is clicked
    Then the data is sorted first by the selected item in step 3 ascending then sorted by the selected item in step 7 descending
    When Data->Sort is clicked
    Then the data is sorted first by the selected item in step 3 ascending then sorted by the selected item in step 7 descending then sorted by the selected item in step 8 descending
    When Undo and Redo are performed
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost

  Scenario: Sort criteria with 1M rows
    Given the application is launched and a sc document is created
    When some data is input and Data->Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen and OK is clicked
    Then the data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened and the data is selected and Data->Sort is clicked again
    And another item is changed in the Then by list and Descending is chosen and OK is clicked
    Then the data is sorted first by the selected item in step 3 ascending then sorted by the selected item in step 7 descending
    When Data->Sort is clicked
    Then the data is sorted first by the selected item in step 3 ascending then sorted by the selected item in step 7 descending then sorted by the selected item in step 8 descending
    When Undo and Redo are performed
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost

  Scenario: Sort criteria with 1024 columns support
    Given the application is launched and a sc document is created
    When some data is input and Data->Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen and OK is clicked
    Then the data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened and the data is selected and Data->Sort is clicked again
    And another item is changed in the Sort by list and Descending is chosen and OK is clicked
    Then the data is sorted by the selected item descending
