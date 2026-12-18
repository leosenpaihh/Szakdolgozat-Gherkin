# Csoport: 54
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-10_Rename_Sheet_name.html

Feature: Spreadsheet sheet operations

Scenario: Remove a sheet from a Spreadsheet document
  Given a new Spreadsheet document is created
  When select a sheet and rename the sheet name
  Then the sheet name is renamed successfully
  When save the document
  Then the document is saved successfully
  When reopen the saved document and verify the sheet name
  Then the document opens successfully and the sheet name matches the changed name

Scenario: Rename sheet name and save
  Given a new Spreadsheet document is created
  When select a sheet and rename the sheet name
  Then the sheet name is renamed successfully
  When save the document
  Then the document is saved successfully
  When reopen the saved document and verify the sheet name
  Then the document opens successfully and the sheet name matches the changed name
