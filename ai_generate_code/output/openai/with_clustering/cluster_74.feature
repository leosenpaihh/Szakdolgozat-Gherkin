# Cluster: 74
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Spreadsheet Operations

  Background:
    Given a new Spreadsheet document

  Scenario Outline: Move a sheet in Spreadsheet document
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    When <action5>
    Then <result5>

    Examples:
      | action1                                 | result1                              |
      | The Document create successfully        |                                      |
      | Input some values in Sheet1 cell ranges | The value can input successfully, and the content and cell position should same as expect. |
      | Move this Sheet to other position       | Moved successfully, the Sheet move to correct position in Spreadsheet document, Only this sheet position get changed, it will not affect other sheet, and the sheet name, sheet content should not changed after move |
      | Save the document                        | Save successfully                    |
      | Reopen the document, check the every sheet | Same result as Step 3               |

  Scenario Outline: Copy and paste a sheet in Spreadsheet
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    When <action5>
    Then <result5>

    Examples:
      | action1                                   | result1                              |
      | Create a Spreadsheet document             | SpreadSheet create successfully      |
      | Input some value in Sheet1 cell range     | Input successfully                   |
      | Copy Sheet1, and paste Sheet1 as new sheet to other position in this Spreadsheet document, and set the name for the new Sheet. | Copy and Paste Sheet1 successfully        |
      | Save the document                          | Save document successfully           |
      | Reopen the document, check the copy and paste document | The copy and paste document in correct position in the Spreadsheet document, and have correct Sheet name. At last the content in Copy and Paste sheet should be same. |