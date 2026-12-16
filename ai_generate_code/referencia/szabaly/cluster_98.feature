# Cluster: 98
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 98

# Source: AOOTest-397_FFC252FFCSC_XML_Datarange0235Ignore_blank_-_Date_00026.html
    Scenario: AOOTest-397 FFC252FFCSC XML Datarange0235Ignore blank - Date 00026
        Given Open application
        When Open the sample file 'FFC252FFCSC_XML_Datarange0235.xml'
        When Select any cell of the table, double click it and delete its content to check the application's response.
        When If the expected result for step 3 doesn't occur, then open the sample file 'FFC252FFCSC_XML_Datarange0235.xls'
        When Repeat step 3
        Then Same with step 3
