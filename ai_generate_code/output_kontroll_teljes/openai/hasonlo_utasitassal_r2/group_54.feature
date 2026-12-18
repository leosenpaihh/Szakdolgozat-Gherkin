# Csoport: 54
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-10_Rename_Sheet_name.html

Feature: Spreadsheet Document Management

  Background:
    Given a new Spreadsheet document

  Scenario Outline: Manage sheet in Spreadsheet document
    When <action>
    Then <expected_result>

    Examples:
      | action                                                   | expected_result                                                  |
      | The Spreadsheet document create successfully            | The Spreadsheet document created successfully                  |
      | Select a Sheet, then rename the Sheet name              | The Sheet name renamed successfully                             |
      | Save the document                                        | Save successfully                                               |
      | Reopen the saved document, verify the sheet name        | Open the document successfully, the sheet name should be the same as changed name in step 2 |
