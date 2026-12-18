# Csoport: 54
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-10_Rename_Sheet_name.html

Feature: Spreadsheet sheet management

  Scenario: Remove a sheet from Spreadsheet document
    Given a new Spreadsheet document is created
    Then the Spreadsheet document creates successfully
    When I select a Sheet and rename the Sheet name
    Then the Sheet name is renamed successfully
    When I save the document
    Then the document saves successfully
    When I reopen the saved document and verify the sheet name
    Then the document opens successfully and the sheet name is the same as the changed name

  Scenario: Rename Sheet name and save successfully
    Given a new Spreadsheet document is created
    Then the Spreadsheet document creates successfully
    When I select a Sheet and rename the Sheet name
    Then the Sheet name is renamed successfully
    When I save the document
    Then the document saves successfully
    When I reopen the saved document and verify the sheet name
    Then the document opens successfully and the sheet name is the same as the changed name
