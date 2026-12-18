# Csoport: 74
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: SpreadSheet sheet operations

  Scenario: Move a sheet in SpreadSheet document
    Given a new SpreadSheet document is created
    When values are input in Sheet1 cell ranges
    And this Sheet is moved to another position
    And the document is saved
    And the document is reopened and every sheet is checked
    Then the moved Sheet is in the correct position in the SpreadSheet document
    And only this sheet position changed and other sheets are not affected
    And the sheet name and sheet content are unchanged after the move

  Scenario: Copy and paste a sheet in SpreadSheet
    Given a SpreadSheet document is created
    When values are input in Sheet1 cell range
    And Sheet1 is copied and pasted as a new sheet to another position in this SpreadSheet document with a new name
    And the document is saved
    And the document is reopened and the copied and pasted document is checked
    Then the copied and pasted document is in the correct position in the SpreadSheet document
    And the new sheet has the correct name
    And the content in the copied and pasted sheet is the same
