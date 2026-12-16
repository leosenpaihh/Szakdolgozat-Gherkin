# Cluster: 160
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 160

# Source: AOOTest-19_Change_Sheet_Tab_color.html
    Scenario: AOOTest-19 Change Sheet Tab color
        Given New a SpreadSheet Document
        When Change a sheet tab color
        When Copy the color sheet to other Sheet
        When Save the SpreadSheet document
        When Reopen the document, check the sheet color
        Then Save as before save
