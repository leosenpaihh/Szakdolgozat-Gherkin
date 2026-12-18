# Csoport: 74
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: SpreadSheet sheet operations

  Scenario: Move a sheet in SpreadSheet document
    Given a new SpreadSheet document is created
    And values are input in Sheet1 cell ranges
    When the sheet is moved to another position
    Then the sheet is moved to the correct position in the document
    And only the moved sheet position changes
    And other sheets are not affected
    And the sheet name and content remain unchanged
    When the document is saved
    Then the document is saved successfully
    When the document is reopened and every sheet is checked
    Then the result is the same as after the move

  Scenario: Copy and paste a sheet in SpreadSheet document
    Given a new SpreadSheet document is created
    And values are input in Sheet1 cell range
    When Sheet1 is copied and pasted as a new sheet to another position in the document with a new name
    Then the copy and paste operation is successful
    When the document is saved
    Then the document is saved successfully
    When the document is reopened and the copied document is checked
    Then the copied sheet is in the correct position in the document
    And the copied sheet has the correct sheet name
    And the content in the copied sheet is the same as the original
