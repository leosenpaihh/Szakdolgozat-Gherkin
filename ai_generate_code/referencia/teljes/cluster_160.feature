# Cluster: 160
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 160

# Source: AOOTest-19_Change_Sheet_Tab_color.html
    Scenario: AOOTest-19 Change Sheet Tab color
        Given New a SpreadSheet Document
        Then SpreadSheet document create successfully
        When Change a sheet tab color
        Then Color change as expect color successfully
        When Copy the color sheet to other Sheet
        Then Copy successfully including the tab color
        When Save the SpreadSheet document
        Then Save successfully
        When Reopen the document, check the sheet color
        Then Save as before save
