# Csoport: 54
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-10_Rename_Sheet_name.html

Feature: Spreadsheet Sheet Management

Scenario: Remove a sheet from SpreadSheet document
Given a new SpreadSheet document is created
When I select a sheet and rename the sheet name
And I save the document
And I reopen the saved document
Then the sheet name should match the renamed name from the previous step

Scenario: Rename Sheet name
Given a new SpreadSheet document is created
When I select a sheet and rename the sheet name
And I save the document
Then the document should be saved successfully
And when I reopen the saved document
Then the sheet name should match the renamed name from the previous step
