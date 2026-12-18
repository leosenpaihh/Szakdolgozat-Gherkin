# Csoport: 74
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: SpreadSheet Sheet Management

  Scenario: Move a sheet in SpreadSheet
    Given a new SpreadSheet document
    When I input values in Sheet1 cell ranges
    Then the values are input successfully and content and position match expectations
    When I move the sheet to another position
    Then the sheet is moved to the correct position
    And only the target sheet position changes without affecting other sheets
    And the sheet name and content remain unchanged
    When I save the document
    Then the document is saved successfully
    When I reopen the document
    Then the sheet is in the correct position with original content

  Scenario: Copy and paste a sheet in SpreadSheet
    Given a new SpreadSheet document
    When I input values in Sheet1 cell range
    Then the values are input successfully
    When I copy Sheet1 and paste it as a new sheet at another position
    And I set the name for the new sheet
    Then the sheet is copied and pasted successfully
    When I save the document
    Then the document is saved successfully
    When I reopen the document
    Then the new sheet exists in the correct position
    And the new sheet has the correct name
    And the content in the new sheet matches the original sheet
