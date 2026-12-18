# Cluster: 98
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 98

# Source: AOOTest-397_FFC252FFCSC_XML_Datarange0235Ignore_blank_-_Date_00026.html
    Scenario: AOOTest-397 FFC252FFCSC XML Datarange0235Ignore blank - Date 00026
        Given Open application
        When Open the sample file 'FFC252FFCSC_XML_Datarange0235.xml'
        Then The sample file is opened correctly.
        When Select any cell of the table, double click it and delete its content to check the application's response.
        Then The content can be deleted successfully.
        When If the expected result for step 3 doesn't occur, then open the sample file 'FFC252FFCSC_XML_Datarange0235.xls'
        Then The sample file is opened correctly.
        When Repeat step 3
        Then Same with step 3
