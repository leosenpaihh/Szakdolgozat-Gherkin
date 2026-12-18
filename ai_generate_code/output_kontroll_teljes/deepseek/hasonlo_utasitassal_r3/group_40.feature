# Csoport: 40
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html

Feature: Sort Criteria

  Background:
    Given the application is launched and a spreadsheet document is created
    And some data is entered into the document

  Scenario Outline: Sort by first, second, or third criteria
    When the user clicks Data > Sort in the main menu
    Then the Sort dialog pops up
    When the user selects "<firstCriterion>" in the Sort by list and chooses "<firstOrder>" and clicks OK
    Then the data is sorted by the selected item in "<firstOrder>" order
    When the user performs Undo and Redo several times
    Then the operations work correctly
    When the user saves and closes the document
    And reopens the document and selects the data and clicks Data > Sort again
    Then the Sort dialog pops up
    When the user changes "<secondCriterion>" in the "<secondField>" list and chooses "<secondOrder>" and clicks OK
    Then the data is sorted first by "<firstCriterion>" in "<firstOrder>" order then by "<secondCriterion>" in "<secondOrder>" order
    When the user clicks Data > Sort
    Then the data is sorted first by "<firstCriterion>" in "<firstOrder>" order then by "<secondCriterion>" in "<secondOrder>" order then by "<thirdCriterion>" in "<thirdOrder>" order
    When the user performs Undo and Redo
    Then the operations work correctly
    When the user saves and closes the document
    And reopens the document
    Then the data sort is not lost

    Examples:
      | firstCriterion | firstOrder | secondField | secondCriterion | secondOrder | thirdCriterion | thirdOrder |
      | Column A       | Ascending  | Then by     | Column B        | Descending  | Column C       | Descending |
      | Column A       | Ascending  | Sort by     | Column B        | Descending  | Column B       | Descending |
      | Column A       | Ascending  | Then by     | Column B        | Descending  | Column B       | Descending |
