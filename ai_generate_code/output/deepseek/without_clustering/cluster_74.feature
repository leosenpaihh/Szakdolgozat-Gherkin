# Cluster: 74
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
Feature: Move a sheet in SpreadSheet document

Scenario: Move a sheet in SpreadSheet document
  Given a new SpreadSheet document is created successfully
  When inputting some values in Sheet1 cell ranges
  Then the value can input successfully and the content and cell position should be the same as expected
  When moving this Sheet to another position
  Then the Sheet is moved successfully to the correct position in the SpreadSheet document
  And only this sheet position is changed and it does not affect other sheets
  And the sheet name and sheet content should not change after move
  When saving the document
  Then the document is saved successfully
  When reopening the document and checking every sheet
  Then the result is the same as Step 3

# Source: AOOTest-12_Copy_and_paster_a_sheet.html
Feature: Copy and paste a sheet in SpreadSheet

Scenario: Copy and paste a sheet in SpreadSheet document
  Given Create a SpreadSheet document
  Then SpreadSheet create successfully
  When Input some value in Sheet1 cell range
  Then Input successfully
  When Copy Sheet1, and paste Sheet1 as new sheet to other position in this SpreadSheet document, and set the name for the new Sheet.
  Then Copy and Paste Sheet1 successfully
  When Save the document
  Then Save document successfully
  When Reopen the document, check the copy and paste document
  Then The copy and paste document in correct position in the SpreadSheet document, and have correct Sheet name. At last the content in Copy and Paste sheet should be same.

