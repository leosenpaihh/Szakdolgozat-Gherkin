# Cluster: 54
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 54

# Source: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
    Scenario: AOOTest-11 Remove a sheet from SpreadSheet document
        Given New a SpreadSheet document
        When Select a Sheet, then rename the Sheet name
        When Save the document
        When Reopen the saved document, verify the sheet name
        Then Open the document successfully, the sheet name shoud same as changed name in step 2

# Source: AOOTest-10_Rename_Sheet_name.html
    Scenario: AOOTest-10 Rename Sheet name
        Given New a SpreadSheet document
        When Select a Sheet, then rename the Sheet name
        When Save the document
        When Reopen the saved document, verify the sheet name
        Then Open the document successfully, the sheet name shoud same as changed name in step 2
