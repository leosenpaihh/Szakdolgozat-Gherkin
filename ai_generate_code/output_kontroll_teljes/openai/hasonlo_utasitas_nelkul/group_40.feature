# Csoport: 40
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html

Feature: Sort Criteria Functionality

  Background: 
    Given the application is launched 
    And an sc document is created 

  Scenario: Sort third by
    When some data is inputted 
    And Data-)Sort is clicked in the main menu 
    Then the sort dialog pops up
    When an item is selected in the 'Sort by' list and 'Ascending' is chosen then OK is clicked 
    Then data is sorted by the selected item ascending 
    And Undo and Redo are performed several times 
    Then it works correctly 
    And the document is saved and closed 
    When the document is reopened and the data is selected then Data-)Sort is clicked again 
    When in the Sort dialog, another item in the 'Then by' list is selected and 'Descending' is chosen then OK is clicked 
    Then data is sorted first by the selected item in step 3 ascending then sorted by the selected item in step 7 descending 
    When Data-)Sort is clicked 
    Then data is sorted first by the selected item in step 3 ascending then sorted by the selected item in step 7 descending then sorted by the selected item in step 8 descending 
    And Undo and Redo are performed 
    Then it works correctly 
    And the document is saved and closed 
    When the document is reopened 
    Then data sort is not lost

  Scenario: Sort third by alternative case
    When some data is inputted 
    And Data-)Sort is clicked in the main menu 
    Then the sort dialog pops up
    When an item is selected in the 'Sort by' list and 'Ascending' is chosen then OK is clicked 
    Then data is sorted by the selected item ascending 
    And Undo and Redo are performed several times 
    Then it works correctly 
    And the document is saved and closed 
    When the document is reopened and the data is selected then Data-)Sort is clicked again 
    When in the Sort dialog, another item in the 'Then by' list is selected and 'Descending' is chosen then OK is clicked 
    Then data is sorted first by the selected item in step 3 ascending then sorted by the selected item in step 7 descending 
    When Data-)Sort is clicked 
    Then data is sorted first by the selected item in step 3 ascending then sorted by the selected item in step 7 descending then sorted by the selected item in step 8 descending 
    And Undo and Redo are performed 
    Then it works correctly 
    And the document is saved and closed 
    When the document is reopened 
    Then data sort is not lost

  Scenario: Sort first by
    When some data is inputted 
    And Data-)Sort is clicked in the main menu 
    Then the sort dialog pops up
    When an item is selected in the 'Sort by' list and 'Ascending' is chosen then OK is clicked 
    Then data is sorted by the selected item ascending 
    And Undo and Redo are performed several times 
    Then it works correctly 
    And the document is saved and closed 
    When the document is reopened and the data is selected then Data-)Sort is clicked again 
    When in the Sort dialog, another item in the 'Sort by' list is selected and 'Descending' is chosen then OK is clicked 
    Then data is sorted by the selected item descending 

  Scenario: Sort second by
    When some data is inputted 
    And Data-)Sort is clicked in the main menu 
    Then the sort dialog pops up
    When an item is selected in the 'Sort by' list and 'Ascending' is chosen then OK is clicked 
    Then data is sorted by the selected item ascending 
    And Undo and Redo are performed several times 
    Then it works correctly 
    And the document is saved and closed 
    When the document is reopened and the data is selected then Data-)Sort is clicked again 
    When in the Sort dialog, another item in the 'Then by' list is selected and 'Descending' is chosen then OK is clicked 
    Then data is sorted first by the selected item in step 3 ascending then sorted second by the selected item in step 7 descending 

  Scenario: Support 1024 Columns Sort first by
    When some data is inputted 
    And Data-)Sort is clicked in the main menu 
    Then the sort dialog pops up
    When an item is selected in the 'Sort by' list and 'Ascending' is chosen then OK is clicked 
    Then data is sorted by the selected item ascending 
    And Undo and Redo are performed several times 
    Then it works correctly 
    And the document is saved and closed 
    When the document is reopened and the data is selected then Data-)Sort is clicked again 
    When in the Sort dialog, another item in the 'Sort by' list is selected and 'Descending' is chosen then OK is clicked 
    Then data is sorted by the selected item descending
