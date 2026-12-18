# Csoport: 74
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: Move a sheet in Spreadsheet

  Background: 
    Given a new Spreadsheet document

  Scenario: Move a sheet in Spreadsheet document
    When the document is created successfully
    And input some values in Sheet1 cell ranges
    Then the value can input successfully, and the content and cell position should be the same as expected
    When I move this Sheet to another position
    Then moved successfully, the Sheet moves to the correct position in Spreadsheet document
    And only this sheet position gets changed, it will not affect other sheets
    And the sheet name and sheet content should not change after the move
    When I save the document
    Then saved successfully
    When I reopen the document and check every sheet
    Then same result as the previous step

Feature: Copy and paste a sheet in Spreadsheet

  Background: 
    Given a new Spreadsheet document

  Scenario: Copy and paste a sheet in Spreadsheet
    When the Spreadsheet is created successfully
    And input some value in Sheet1 cell range
    Then input successfully
    When I copy Sheet1 and paste Sheet1 as a new sheet to another position in this Spreadsheet document, and set the name for the new Sheet
    Then copy and paste Sheet1 successfully
    When I save the document
    Then saved successfully
    When I reopen the document and check the copy and paste document
    Then the copy and paste document is in the correct position in the Spreadsheet document
    And has the correct Sheet name
    And the content in Copy and Paste sheet should be the same
