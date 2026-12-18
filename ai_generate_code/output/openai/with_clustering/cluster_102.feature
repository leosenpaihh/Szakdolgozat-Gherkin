# Cluster: 102
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Sorting Options in Application

  Background:
    Given the application is launched and a spreadsheet document is created

  Scenario Outline: Sort options and verify results
    When <action1>
    Then <expectedResult1>

    When <action2>
    Then <expectedResult2>

    When <action3>
    Then <expectedResult3>

    When <action4>
    Then <expectedResult4>

    When <action5>
    Then <expectedResult5>

    When <action6>
    Then <expectedResult6>

    When <action7>
    Then <expectedResult7>

    When <action8>
    Then <expectedResult8>

    Examples:
      | action1                                                                           | expectedResult1                                               |
      | Input some data.                                                                 | Sort dialog pops up.                                         |
      | Select an item in 'Sort by' list and choose 'Ascending'.                        | Verify data is sorted by the selected item ascending.       |
      | Undo * Redo for several times.                                                   | Work correctly.                                             |
      | Move focus to another sheet then select a cell range.                           | A named range is created.                                   |
      | Set focus to the original data.                                                  |                                                             |
      | Select an item in 'Sort by' list and choose 'Ascending'.                        | Verify data is sorted by the selected item ascending.       |
      | Undo * Redo for several times.                                                   | Work correctly.                                             |
      | Save and close document.                                                          |                                                             |
      | Reopen document.                                                                  | Verify data sort is not lost.                               |

  Scenario Outline: Multiple sort data overlap
    When <action1>
    Then <expectedResult1>

    When <action2>
    Then <expectedResult2>

    When <action3>
    Then <expectedResult3>

    When <action4>
    Then <expectedResult4>

    When <action5>
    Then <expectedResult5>

    When <action6>
    Then <expectedResult6>

    When <action7>
    Then <expectedResult7>

    When <action8>
    Then <expectedResult8>

    Examples:
      | action1                                                                 | expectedResult1                                               |
      | Input some data into document.                                          |                                                             |
      | Set focus in this data range and click Data-)Sort.                    | Sort dialog pops up.                                         |
      | Select an item in 'Sort by' list then choose Ascending.                | Verify data is sorted according to the setting.             |
      | Undo * Redo for several times.                                          | Work correctly.                                             |
      | Input another data into same sheet.                                     |                                                             |
      | Set focus in data2 and click Data-)Sort.                               | Sort dialog pops up.                                        |
      | Select an item in 'Sort by' list then choose Ascending.                | Verify data is sorted according to the setting.             |
      | Save * close document.                                                  |                                                             |
      | Reopen document.                                                         | Sort is not lost.                                          |

  Scenario Outline: Multiple sort no data overlap
    When <action1>
    Then <expectedResult1>

    When <action2>
    Then <expectedResult2>

    When <action3>
    Then <expectedResult3>

    When <action4>
    Then <expectedResult4>

    When <action5>
    Then <expectedResult5>

    When <action6>
    Then <expectedResult6>

    When <action7>
    Then <expectedResult7>

    When <action8>
    Then <expectedResult8>

    Examples:
      | action1                                                                 | expectedResult1                                               |
      | Input some data into document.                                          |                                                             |
      | Set focus in this data range and click Data-)Sort.                    | Sort dialog pops up.                                         |
      | Select an item in 'Sort by' list then choose Ascending.                | Verify data is sorted according to the setting.             |
      | Undo * Redo for several times.                                          | Work correctly.                                             |
      | Input another data into same sheet.                                     |                                                             |
      | Set focus in data2 and click Data-)Sort.                               | Sort dialog pops up.                                        |
      | Select an item in 'Sort by' list then choose Ascending.                | Verify data is sorted according to the setting.             |
      | Undo * Redo for several times.                                          | Work correctly.                                             |
      | Open Sort dialog and check its setting.                                 | Verify the latter created sort parameter overwrites the prior sort parameter. |
      | Save * close document.                                                  |                                                             |
      | Reopen document.                                                         | Sort result and parameter are not lost.                     |