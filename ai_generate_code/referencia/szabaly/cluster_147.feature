# Cluster: 147
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 147

# Source: AOOTest-7_Insert_new_sheet.html
    Scenario: AOOTest-7 Insert new sheet
        Given New a SpreadSheet
        When Insert a Sheet with Sheet name and Sheet position
        When Save the SpreadSheet document
        When Reopen the document you saved in step 3, check the insert Sheet
        Then The document open successfully, and the insert sheet name saved with correct sheet name and sheet position.
