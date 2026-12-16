# Cluster: 40
# AI: GEMINI
# Tesztesetek száma: 5

Feature: Spreadsheet Data Sorting

  Background:
    Given the application is launched and a spreadsheet document is created
    And some data is input into the document

  Scenario Outline: Perform multi-level data sorting
    When I click Data then Sort in the main menu
    And I select "<SortByItem>" in 'Sort by' list and choose "<SortByOrder>" then click OK
    Then the data is sorted by "<SortByItem>" in "<SortByOrder>" order
    And performing Undo and Redo operations works correctly
    And I save and close the document
    And I re-open the document and select the data and click Data then Sort again
    And I select "<ThenByItem1>" in 'Then by' list and choose "<ThenByOrder1>" then click OK
    Then the data is sorted first by "<SortByItem>" in "<SortByOrder>" then by "<ThenByItem1>" in "<ThenByOrder1>"
    When I click Data then Sort
    And I select "<ThenByItem2>" in 'Then by' list and choose "<ThenByOrder2>" then click OK
    Then the data is sorted first by "<SortByItem>" in "<SortByOrder>" then by "<ThenByItem1>" in "<ThenByOrder1>" then by "<ThenByItem2>" in "<ThenByOrder2>"
    And performing Undo and Redo operations works correctly
    And I save and close the document
    And I re-open the document
    Then the data sort state is preserved

    Examples:
      | SortByItem | SortByOrder | ThenByItem1 | ThenByOrder1 | ThenByItem2 | ThenByOrder2 |
      | Column A   | Ascending   | Column B    | Descending   | Column C    | Descending   |

  Scenario Outline: Perform single-level data sorting
    When I click Data then Sort in the main menu
    And I select "<FirstSortItem>" in 'Sort by' list and choose "<FirstSortOrder>" then click OK
    Then the data is sorted by "<FirstSortItem>" in "<FirstSortOrder>" order
    And performing Undo and Redo operations works correctly
    And I save and close the document
    And I re-open the document and select the data and click Data then Sort again
    And I select "<SecondSortItem>" in 'Sort by' list and choose "<SecondSortOrder>" then click OK
    Then the data is sorted by "<SecondSortItem>" in "<SecondSortOrder>" order

    Examples:
      | FirstSortItem | FirstSortOrder | SecondSortItem | SecondSortOrder |
      | Column A      | Ascending      | Column B       | Descending      |
      | Column A      | Ascending      | Column A       | Descending      |

  Scenario Outline: Perform two-level data sorting
    When I click Data then Sort in the main menu
    And I select "<FirstSortItem>" in 'Sort by' list and choose "<FirstSortOrder>" then click OK
    Then the data is sorted by "<FirstSortItem>" in "<FirstSortOrder>" order
    And performing Undo and Redo operations works correctly
    And I save and close the document
    And I re-open the document and select the data and click Data then Sort again
    And I select "<SecondSortItem>" in 'Then by' list and choose "<SecondSortOrder>" then click OK
    Then the data is sorted first by "<FirstSortItem>" in "<FirstSortOrder>" then sorted second by the "<SecondSortItem>" in "<SecondSortOrder>"

    Examples:
      | FirstSortItem | FirstSortOrder | SecondSortItem | SecondSortOrder |
      | Column A      | Ascending      | Column B       | Descending      |