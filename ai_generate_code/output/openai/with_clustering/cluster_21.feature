# Cluster: 21
# AI: OPENAI
# Tesztesetek száma: 9

Feature: Sort Options in Spreadsheet

  Background:
    Given Launch application then create a sc document.

  Scenario Outline: Sorting options and verifying results
    When Input some data <data>
    And Sort dialog pops up.
    And Select an item in 'Sort by' list and choose 'Ascending'.
    Then Verify data is sorted by the selected item ascending <sort_type>
    And Undo * Redo for several times.
    Then Work correctly.
    And Save and close document.
    And Reopen document.
    Then Verify data sort is not lost.

  Examples:
    | data                                               | sort_type                               |
    | ''                                                | from left to right                     |
    | 'red yellow blue green white black'              | in alphabet order                      |
    | 'UpperCase lowerCase'                             | case sensitively                       |
    | ''                                                | by selected item ascending             |
    | ''                                                | by selected item ascending             |
    | 'Chinese characters'                              | in Pinyin order                        |
    | 'data with different Currency setting'            | include its format                     |
    | ''                                                | by selected item ascending             |
    | ''                                                | by selected item ascending             |
    | 'custom order in Entries field'                   | in custom order                        |