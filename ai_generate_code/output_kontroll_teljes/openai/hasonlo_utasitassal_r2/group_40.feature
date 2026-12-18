# Csoport: 40
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html

Feature: Data Sorting in Application

  Background:
    Given Launch application then create a sc document
    And Input some data then click Data-)Sort in main menu
    And Sort dialog pops up

  Scenario Outline: Verify sorting functionality
    When Select an item in '<SortBy>' list and choose '<SortOrder>' then click OK
    Then Verify data is sorted by the selected item <ExpectedOrder>

    Examples:
      | SortBy      | SortOrder  | ExpectedOrder                                      |
      | 'Sort by'   | 'Ascending'| ascending                                           |
      | 'Then by'   | 'Descending'| first by the selected item in previous step ascending then sorted by selected item descending|

  Scenario: Undo and Redo functionality
    When Undo * Redo for several times
    Then Work correctly

  Scenario: Save and close document
    When Save and close document
    Then Re-open document and select the data and click Data-)Sort again

  Scenario: Verify data sort persistence
    Then Verify data sort is not lost

  Scenario Outline: Test additional sorting criteria
    When In Sort dialog, <Action>
    Then Verify data is sorted as expected based on <Description>
  
    Examples:
      | Action                                               | Description                                                                                      |
      | "change another item in 'Then by' list and choose 'Descending' and click OK" | first by the selected item in step 3 ascending then sorted second by the selected item in step 7 descending |
      | "change another item in 'Sort by' list and choose 'Descending' and click OK"   | by the selected item descending                                                        |
