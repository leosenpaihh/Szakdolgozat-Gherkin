# Csoport: 40
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html

Feature: Sorting Data in Application

  Background:
    Given the user launches the application and creates a sc document
    And the user inputs some data and clicks Data-)Sort in the main menu
  
  Scenario Outline: Sorting data based on various criteria
    When the user selects an item in 'Sort by' list and chooses '<sort_order_1>' and clicks OK
    Then the system verifies data is sorted by the selected item <sort_order_1>
    And the user performs Undo * Redo for several times
    And the user saves and closes the document
    And the user re-opens the document and selects the data and clicks Data-)Sort again
    When the user changes the item in '<then_by>' list and chooses '<sort_order_2>' and clicks OK
    Then the system verifies data is sorted first by the selected item in step 3 <sort_order_1> and then sorted by the selected item in step 7 <sort_order_2>
    And the user clicks Data-)Sort
    Then the system verifies data is sorted following the order <sort_order_1> then <sort_order_2>
    And the user performs Undo * Redo
    And the user saves and closes the document
    And the user reopens the document
    Then the system verifies data sort is not lost

  Examples:
    | sort_order_1 | then_by             | sort_order_2 |
    | Ascending     | Then by             | Descending    |
    | Ascending     | Then by             | Descending    |
    | Ascending     | Sort by             | Descending    |
    | Ascending     | Then by             | Descending    |
