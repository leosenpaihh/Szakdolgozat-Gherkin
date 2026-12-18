# Csoport: 40
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html

Feature: Data Sorting in SC Document

  Background:
    Given Launch application then create a sc document
    And Input some data then click Data-)Sort in main menu

  Scenario Outline: Sorting data in various criteria
    When Select an item in '<SortBy>' list and choose '<Order>' then click OK
    Then Verify data is sorted by the selected item <ExpectedResult>
    And Undo * Redo for several times
    And Save and close document
    And Re-open document and select the data and click Data-)Sort again
    When In Sort dialog, change another item in '<ThenBy>' list and choose '<ThenOrder>' and click OK
    Then Verify data is sorted first by the selected item <SortBy> <Order> then sorted by selected item <ThenBy> <ThenOrder>
    When Click Data-)Sort
    Then Verify data is sorted first by the selected item <SortBy> <Order> then sorted by selected item <ThenBy> <ThenOrder> then sorted by selected item <FinalBy> <FinalOrder>
    And Undo * Redo
    And Save and close document
    And Reopen document
    Then Verify data sort is not lost

  Examples:
    | SortBy    | Order     | ExpectedResult                               | ThenBy       | ThenOrder  | FinalBy | FinalOrder |
    | Sort by   | Ascending | ascending                                     | Then by      | Descending |          |            |
    | Sort by   | Ascending | ascending                                     | Then by      | Descending |          |            |
    | Sort by   | Ascending | ascending                                     | Then by      | Descending |          |            |
    | Sort by   | Ascending | ascending                                     | Then by      | Descending |          |            |
