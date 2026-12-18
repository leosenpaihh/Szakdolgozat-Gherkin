# Csoport: 102
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html

Feature: Sort Options Functionality

  Background:
    Given the application is launched and a new spreadsheet document is created

  Scenario Outline: Data sorting and verification
    When <action>
    Then <expected_result>

    Examples:
      | action                                                     | expected_result                                   |
      | Input some data.                                         |                                                   |
      | Sort dialog pops up after clicking Data-)Sort.          | Sort dialog pops up.                              |
      | Select an item in 'Sort by' list and choose 'Ascending'.| Verify data is sorted by the selected item ascending and case sensitively. |
      | Undo * Redo for several times.                           | Work correctly.                                   |
      | Input another data into the same sheet.                 |                                                   |
      | Sort dialog pops up after clicking Data-)Sort again.     | Sort dialog pops up.                              |
      | Select an item in 'Sort by' list and choose 'Ascending'.| Verify data is sorted according to the setting.   |
      | Save and close document.                                 |                                                   |
      | Reopen document.                                        | Verify data sort is not lost.                     |

  Scenario: Multiple sort with data overlap
    Given the user has input some data into the document
    When the user sets focus in this data range and clicks Data-)Sort
    Then the sort dialog pops up
    When the user selects an item in 'Sort by' list then chooses Ascending
    Then the data is sorted according to the setting
    When the user undoes and redoes several times
    Then the operations work correctly
    When the user inputs another data into the same sheet
    And the user sets focus in data2 and clicks Data-)Sort
    Then the sort dialog pops up
    When the user selects an item in 'Sort by' list then chooses Ascending
    Then the data is sorted according to the setting
    When the user saves and closes the document
    Then the sort is not lost when document is reopened

  Scenario: Multiple sort with no data overlap
    Given the user has input some data into the document
    When the user sets focus in this data range and clicks Data-)Sort
    Then the sort dialog pops up
    When the user selects an item in 'Sort by' list then chooses Ascending
    Then the data is sorted according to the setting
    When the user undoes and redoes several times
    Then the operations work correctly
    When the user inputs another data into the same sheet
    And the user sets focus in data2 and clicks Data-)Sort
    Then the sort dialog pops up
    When the user selects an item in 'Sort by' list then chooses Ascending
    Then the data is sorted according to the setting
    When the user undoes and redoes several times
    Then the operations work correctly
    When the user opens the Sort dialog and checks its setting
    Then the latter created sort parameter overwrites the prior sort parameter
    When the user saves and closes the document
    Then the sort result and parameter are not lost when document is reopened
