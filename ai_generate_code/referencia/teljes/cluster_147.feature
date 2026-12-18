# Cluster: 147
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 147

# Source: AOOTest-7_Insert_new_sheet.html
    Scenario: AOOTest-7 Insert new sheet
        Given New a SpreadSheet
        Then A new SpreadSheet create successfully
        When Insert a Sheet with Sheet name and Sheet position
        Then A new sheet insert into SpreadSheet document successfully, with correct Sheet name and Sheet position you set.
        When Save the SpreadSheet document
        Then SpreadSheet document save successfully
        When Reopen the document you saved in step 3, check the insert Sheet
        Then The document open successfully, and the insert sheet name saved with correct sheet name and sheet position.
