# Csoport: 74
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: SpreadSheet Sheet Management

Background:
Given A new SpreadSheet document is created
And Some values are input in Sheet1 cell ranges

Scenario: Move a sheet in SpreadSheet
When I move Sheet1 to a different position
Then The sheet moves to the correct position
And The sheet name and content remain unchanged
And Other sheets are unaffected
When I save the document
And I reopen the document
Then The sheet position remains as moved

Scenario: Copy and paste a sheet
When I copy Sheet1
And I paste it as a new sheet at a different position
And I set a name for the new sheet
Then The new sheet is created at the correct position with the correct name
And The content of the new sheet matches Sheet1
When I save the document
And I reopen the document
Then The new sheet exists with the correct name and content
