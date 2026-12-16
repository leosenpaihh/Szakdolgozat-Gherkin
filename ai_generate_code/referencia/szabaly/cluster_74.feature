# Cluster: 74
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 74

# Source: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
    Scenario: AOOTest-17 Move a sheet in SpreadSheet
        Given New a SpreadSheet document
        When Input some values in Sheet1 cell ranges
        When Move this Sheet to other position
        When Save the document
        When Reopen the document, check the every sheet
        Then Same result as Step 3

# Source: AOOTest-12_Copy_and_paster_a_sheet.html
    Scenario: AOOTest-12 Copy and paster a sheet
        Given Create a SpreadSheet document
        When Input some value in Sheet1 cell range
        When Copy Sheet1, and paste Sheet1 as new sheet to other position in this SpreadSheet document, and set the name for the new Sheet.
        When Save the document
        When Reopen the document, check the copy and paste document
        Then The copy and paste document in correct position in the SpreadSheet document, and have correct Sheet name. At last the content in Copy and Paste sheet should be same.
