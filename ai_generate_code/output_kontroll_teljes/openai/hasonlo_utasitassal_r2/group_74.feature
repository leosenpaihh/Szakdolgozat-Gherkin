# Csoport: 74
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: Manage Sheets in SpreadSheet Document

  Background:
    Given a new SpreadSheet document

  Scenario Outline: Move a sheet in SpreadSheet document
    When <action>
    Then <result>

    Examples:
      | action                                                                                                                                            | result                                                                                                                  |
      | The Document create successfully                                                                                                                 |                                                                                                                       |
      | Input some values in Sheet1 cell ranges                                                                                                          | The value can input successfully, and the content and cell position should same as expect.                           |
      | Move this Sheet to other position                                                                                                                | Moved successfully, the Sheet move to correct position in SpreadSheet document, Only this sheet position get changed, it will not affect other sheet, and the sheet name, sheet content should not changed after move |
      | Save the document                                                                                                                                 | Save successfully                                                                                                    |
      | Reopen the document, check the every sheet                                                                                                        | Same result as Step 3                                                                                                |

  Scenario Outline: Copy and paste a sheet in SpreadSheet
    When <action>
    Then <result>

    Examples:
      | action                                                                                                                                                    | result                                                                                                                                                                      |
      | Create a SpreadSheet document                                                                                                                           | SpreadSheet create successfully                                                                                                                                           |
      | Input some value in Sheet1 cell range                                                                                                                  | Input successfully                                                                                                                                                         |
      | Copy Sheet1, and paste Sheet1 as new sheet to other position in this SpreadSheet document, and set the name for the new Sheet.                          | Copy and Paste Sheet1 successfully                                                                                                                                       |
      | Save the document                                                                                                                                       | Save document successfully                                                                                                                                               |
      | Reopen the document, check the copy and paste document                                                                                                   | The copy and paste document in correct position in the SpreadSheet document, and have correct Sheet name. At last the content in Copy and Paste sheet should be same. |
