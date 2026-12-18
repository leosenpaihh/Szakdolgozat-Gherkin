# Cluster: 124
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 124

# Source: AOOTest-18_Hide_Show_Sheet_in_SpreadSheet_document.html
    Scenario: AOOTest-18 Hide Show Sheet in SpreadSheet document
        Given New a SpreadSheet document
        Then SpreadSheet Document create successfully
        When Input some value in Sheet1 cell range
        Then Input successfully
        When Hide Sheet1
        Then Sheet1 Hide, there are only 2 Sheet, Sheet 2 and Sheet3 display in SpreadSheet Document, and Sheet2 active now
        When Save the document
        Then Document save successfully
        When Reopen the document, Check Sheet1 and other Sheet
        Then Same as step 3
        When Show Sheet1
        Then Sheet1 display now, all sheet is same as before hide sheet.
        When Save the document
        Then Save successfully
        When Reopen the document, check all sheet
        Then Save as step 6
