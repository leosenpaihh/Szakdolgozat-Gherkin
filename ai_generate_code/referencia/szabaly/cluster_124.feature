# Cluster: 124
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 124

# Source: AOOTest-18_Hide_Show_Sheet_in_SpreadSheet_document.html
    Scenario: AOOTest-18 Hide Show Sheet in SpreadSheet document
        Given New a SpreadSheet document
        When Input some value in Sheet1 cell range
        When Hide Sheet1
        When Save the document
        When Reopen the document, Check Sheet1 and other Sheet
        When Show Sheet1
        When Save the document
        When Reopen the document, check all sheet
        Then Save as step 6
