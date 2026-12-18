# Csoport: 40
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html

Feature: Data Sorting Functionality

  Background:
    Given I launch the application
    And I create a spreadsheet document
    And I input data into the spreadsheet

  Scenario Outline: Validate sorting criteria and data persistence
    When I open the Data menu and select Sort
    Then the Sort dialog should pop up
    When I select <sort_by_item> in Sort by list as Ascending and click OK
    Then the data should be sorted by <sort_by_item> ascending
    And performing Undo and Redo operations should work correctly
    And I save and close the document
    And I reopen the document and select the data
    And I click Data then Sort
    And I set <then_by_1> as <order_1> and click OK
    Then the data should be sorted by <sort_by_item> ascending then by <then_by_1> <order_1>
    When I click Data then Sort
    And I set <then_by_2> as <order_2> and click OK
    Then the data should be sorted by <sort_by_item> ascending then by <then_by_1> <order_1> then by <then_by_2> <order_2>
    And performing Undo and Redo operations should work correctly
    And I save and close the document
    And I reopen the document
    Then the data sort should not be lost

    Examples:
      | sort_by_item | then_by_1 | order_1    | then_by_2 | order_2    |
      | Column A     | Column B  | Descending | Column C  | Descending |

  Scenario Outline: Validate single level sorting criteria
    When I open the Data menu and select Sort
    Then the Sort dialog should pop up
    When I select <first_item> in Sort by list as Ascending and click OK
    Then the data should be sorted by <first_item> ascending
    And performing Undo and Redo operations should work correctly
    And I save and close the document
    And I reopen the document and select the data
    And I click Data then Sort
    When I change <first_item> in Sort by list to <second_item> as Descending and click OK
    Then the data should be sorted by <second_item> descending

    Examples:
      | first_item | second_item |
      | Column A   | Column B    |
      | Column A   | Column 1024 |

  Scenario Outline: Validate two level sorting criteria
    When I open the Data menu and select Sort
    Then the Sort dialog should pop up
    When I select <first_item> in Sort by list as Ascending and click OK
    Then the data should be sorted by <first_item> ascending
    And performing Undo and Redo operations should work correctly
    And I save and close the document
    And I reopen the document and select the data
    And I click Data then Sort
    When I select <second_item> in Then by list as Descending and click OK
    Then the data should be sorted by <first_item> ascending then by <second_item> descending

    Examples:
      | first_item | second_item |
      | Column A   | Column B    |
