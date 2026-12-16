# Cluster: 40
# AI: OPENAI
# Tesztesetek száma: 5

Feature: Sort Criteria Functionality

  Background:
    Given Launch application then create a sc document
    And Input some data then click Data-)Sort in main menu
    And Sort dialog pops up

  Scenario Outline: Sorting data in ascending and descending order
    When Select an item in '<sort_by>' list and choose '<sort_order>' then click OK
    Then Verify data is sorted by the selected item <expected_sort>
    And Undo * Redo for several times
    Then Work correctly
    And Save and close document
    And Re-open document and select the data and click Data-)Sort again
    When In Sort dialog, change another item in '<then_by>' list and choose '<then_sort_order>' and click OK
    Then Verify data is sorted first by the selected item <expected_sort_1> then sorted by selected item <expected_sort_2>
    And Click Data-)Sort
    Then Verify data is sorted first by the selected item <expected_sort_1> then sorted by selected item <expected_sort_2> then sorted by selected item <expected_sort_3>
    And Undo * Redo
    Then Work correctly
    And Save and close document
    And Reopen document
    Then Verify data sort is not lost

  Examples:
    | sort_by  | sort_order | expected_sort  | then_by  | then_sort_order | expected_sort_1 | expected_sort_2 | expected_sort_3 |
    | Sort by  | Ascending  | ascending       | Then by  | Descending      | ascending        | descending       | descending       |
    | Sort by  | Ascending  | ascending       | Then by  | Descending      | ascending        | descending       | descending       |
    | Sort by  | Ascending  | ascending       | Sort by  | Descending      | ascending        | descending       | descending       |