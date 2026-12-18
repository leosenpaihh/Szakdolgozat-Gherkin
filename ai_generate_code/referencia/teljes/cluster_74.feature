# Cluster: 74
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 74

# Source: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
    Scenario: AOOTest-17 Move a sheet in SpreadSheet
        Given New a SpreadSheet document
        Then The Document create successfully
        When Input some values in Sheet1 cell ranges
        Then The value can input successfully, and the content and cell position should same as expect.
        When Move this Sheet to other position
        Then Moved successfully, the Sheet move to correct postion in SpreadSheet document, Only this sheet position get changed, it will not affect other sheet, and the sheet name, sheet content should not changed after move
        When Save the document
        Then Save successfully
        When Reopen the document, check the every sheet
        Then Same result as Step 3

# Source: AOOTest-12_Copy_and_paster_a_sheet.html
    Scenario: AOOTest-12 Copy and paster a sheet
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
