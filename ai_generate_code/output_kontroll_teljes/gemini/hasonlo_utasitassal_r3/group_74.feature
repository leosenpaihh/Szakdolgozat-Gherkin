# Csoport: 74
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: Spreadsheet Sheet Management

  Background:
    Given a new SpreadSheet document is created

  Scenario: Move a sheet in SpreadSheet
    Given some values are input in Sheet1 cell ranges
    When the user moves the sheet to a new position
    Then the sheet is moved to the correct position
    And other sheets remain unaffected
    And the sheet name and content remain unchanged
    When the document is saved and reopened
    Then the sheet remains in the correct position with original content

  Scenario: Copy and paste a sheet
    Given some values are input in Sheet1 cell range
    When the user copies Sheet1 and pastes it as a new sheet at a new position
    And the user sets the name for the new sheet
    Then the sheet is copied and pasted successfully
    When the document is saved and reopened
    Then the new sheet is in the correct position
    And the new sheet has the correct name
    And the new sheet content matches the original Sheet1 content
