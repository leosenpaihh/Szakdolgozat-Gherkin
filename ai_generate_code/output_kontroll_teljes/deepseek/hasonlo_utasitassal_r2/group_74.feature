# Csoport: 74
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: Move and copy sheets in a Spreadsheet document

  Scenario: Move a sheet in a Spreadsheet document
    Given a new Spreadsheet document is created
    When values are input in Sheet1 cell ranges
    And Sheet1 is moved to another position in the Spreadsheet document
    And the document is saved
    Then the sheet is moved to the correct position
    And only the moved sheet position is changed
    And the sheet name and content are unchanged after the move
    And the saved document reopens with the same result

  Scenario: Copy and paste a sheet in a Spreadsheet document
    Given a Spreadsheet document is created
    When values are input in Sheet1 cell ranges
    And Sheet1 is copied and pasted as a new sheet to another position with a new name
    And the document is saved
    Then the copied sheet is in the correct position with the correct sheet name
    And the content of the copied sheet is the same as the original
    And the saved document reopens with the copied sheet in the correct position
