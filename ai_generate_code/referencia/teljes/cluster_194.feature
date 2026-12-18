# Cluster: 194
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 194

# Source: AOOTest-756_CoreFunctionFilter-Instant_Filter_ERRORDIALOG.html
    Scenario: AOOTest-756 CoreFunctionFilter-Instant Filter ERRORDIALOG
        Given New a spreadsheet.
        When Select a data range that no data in it
        When Click the menu 'Data -) Filter -) Auto Filter'.
        Then Pop up error message box 'AutoFilter not possible'
        When Check the menu 'Data -) Filter -) Auto Filter'.
        Then There should be no toggle
