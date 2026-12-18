# Csoport: 40
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html

Feature: Spreadsheet Data Sorting

  Background:
    Given I have launched the application
    And I have created a spreadsheet document
    And I have input data into the spreadsheet

  Scenario: AOOTest-335 and AOOTest-339 Sort using three criteria
    When I click Data then Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending and click OK
    Then the data is sorted by the selected item ascending
    When I perform Undo and Redo several times
    Then the operations work correctly
    And I save and close the document
    When I re-open the document and select the data and click Data then Sort
    And I change another item in the Then by list and choose Descending and click OK
    Then the data is sorted first by the initial item ascending then sorted by the second item descending
    When I click Data then Sort
    Then the data is sorted first by the initial item ascending then by the second item descending then by the third item descending
    When I perform Undo and Redo
    Then the operations work correctly
    And I save and close the document
    And I re-open the document and verify the data sort is not lost

  Scenario: AOOTest-337 Sort first by criterion
    When I click Data then Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending and click OK
    Then the data is sorted by the selected item ascending
    When I perform Undo and Redo several times
    Then the operations work correctly
    And I save and close the document
    When I re-open the document and select the data and click Data then Sort
    And I change an item in the Sort by list and choose Descending and click OK
    Then the data is sorted by the selected item descending

  Scenario: AOOTest-338 Sort second by criterion
    When I click Data then Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending and click OK
    Then the data is sorted by the selected item ascending
    When I perform Undo and Redo several times
    Then the operations work correctly
    And I save and close the document
    When I re-open the document and select the data and click Data then Sort
    And I select another item in the Then by list and choose Descending and click OK
    Then the data is sorted first by the initial item ascending then sorted second by the selected item descending

  Scenario: AOOTest-350 Support 1024 Columns Sort first by criterion
    When I click Data then Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending and click OK
    Then the data is sorted by the selected item ascending
    When I perform Undo and Redo several times
    Then the operations work correctly
    And I save and close the document
    When I re-open the document and select the data and click Data then Sort
    And I change an item in the Sort by list and choose Descending and click OK
    Then the data is sorted by the selected item descending
