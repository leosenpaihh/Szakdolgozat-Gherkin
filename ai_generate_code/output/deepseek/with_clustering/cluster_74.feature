# Cluster: 74
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Spreadsheet sheet manipulation

  Scenario Outline: Move a sheet in a spreadsheet document
    Given a new Spreadsheet document is created
    When values are input in Sheet1 cell ranges
    And Sheet1 is moved to another position
    And the document is saved
    And the document is reopened
    Then every sheet matches the expected result

    Examples:
      | action | expected |
      | New a SpreadSheet document | The Document create successfully |
      | Input some values in Sheet1 cell ranges | The value can input successfully, and the content and cell position should same as expect. |
      | Move this Sheet to other position | Moved successfully, the Sheet move to correct position in SpreadSheet document, Only this sheet position get changed, it will not affect other sheet, and the sheet name, sheet content should not changed after move |
      | Save the document | Save successfully |
      | Reopen the document, check the every sheet | Same result as Step 3 |

  Scenario Outline: Copy and paste a sheet in a spreadsheet
    Given a Spreadsheet document is created
    When values are input in Sheet1 cell range
    And Sheet1 is copied and pasted as a new sheet to another position with a new name
    And the document is saved
    And the document is reopened
    Then the copied and pasted sheet is in the correct position with the correct name and content

    Examples:
      | action | expected |
      | Create a SpreadSheet document | SpreadSheet create successfully |
      | Input some value in Sheet1 cell range | Input successfully |
      | Copy Sheet1, and paste Sheet1 as new sheet to other position in this SpreadSheet document, and set the name for the new Sheet. | Copy and Paste Sheet1 successfully |
      | Save the document | Save document successfully |
      | Reopen the document, check the copy and paste document | The copy and paste document in correct position in the SpreadSheet document, and have correct Sheet name. At last the content in Copy and Paste sheet should be same. |