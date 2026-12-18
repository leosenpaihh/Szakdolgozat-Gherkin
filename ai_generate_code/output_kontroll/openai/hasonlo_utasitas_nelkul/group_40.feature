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
    Given the user launches the application and creates a sc document

  Scenario: Sort third by ascending and descending
    When the user inputs some data and clicks Data->Sort in the main menu
    Then the sort dialog pops up
    When the user selects an item in the 'Sort by' list and chooses 'Ascending' then clicks OK
    Then the data is sorted by the selected item ascending
    When the user undoes and redoes the action several times
    Then the undo and redo work correctly
    When the user saves and closes the document
    When the user re-opens the document, selects the data, and clicks Data->Sort again
    When the user changes another item in the 'Then by' list, chooses 'Descending', and clicks OK
    Then the data is sorted first by the selected item in ascending order and then by the selected item in descending order
    When the user clicks Data->Sort
    Then the data is sorted first by the selected item in ascending order, then by the selected item in descending order, and finally by the selected item in descending order
    When the user undoes and redoes the action
    Then the undo and redo work correctly
    When the user saves and closes the document
    When the user reopens the document
    Then the data sort is not lost

  Scenario: Sort second by ascending and descending
    When the user inputs some data and clicks Data->Sort in the main menu
    Then the sort dialog pops up
    When the user selects an item in the 'Sort by' list and chooses 'Ascending' then clicks OK
    Then the data is sorted by the selected item ascending
    When the user undoes and redoes the action several times
    Then the undo and redo work correctly
    When the user saves and closes the document
    When the user re-opens the document, selects the data, and clicks Data->Sort again
    When the user selects another item in the 'Then by' list, chooses 'Descending', and clicks OK
    Then the data is sorted first by the selected item in ascending order and then second by the selected item in descending order

  Scenario: Sort first by ascending and descending
    When the user inputs some data and clicks Data->Sort in the main menu
    Then the sort dialog pops up
    When the user selects an item in the 'Sort by' list and chooses 'Ascending' then clicks OK
    Then the data is sorted by the selected item ascending
    When the user undoes and redoes the action several times
    Then the undo and redo work correctly
    When the user saves and closes the document
    When the user re-opens the document, selects the data, and clicks Data->Sort again
    When the user changes another item in the 'Sort by' list, chooses 'Descending', and clicks OK
    Then the data is sorted by the selected item descending

  Scenario: Support 1024 Columns Sort first by ascending and descending
    When the user inputs some data and clicks Data->Sort in the main menu
    Then the sort dialog pops up
    When the user selects an item in the 'Sort by' list and chooses 'Ascending' then clicks OK
    Then the data is sorted by the selected item ascending
    When the user undoes and redoes the action several times
    Then the undo and redo work correctly
    When the user saves and closes the document
    When the user re-opens the document, selects the data, and clicks Data->Sort again
    When the user changes another item in the 'Sort by' list, chooses 'Descending', and clicks OK
    Then the data is sorted by the selected item descending
