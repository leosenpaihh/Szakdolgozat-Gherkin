# Cluster: 99
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 99

# Source: AOOTest-314_Support_CoreFunction_Only_one_filter_exist_in_one_sheet.html
    Scenario: AOOTest-314 Support CoreFunction Only one filter exist in one sheet
        Given Launch application and open sample file
        Then Sample File is opened successfully.
        When Instant Filer one column, say : Column A
        Then Filter icon button should be added at the top right corner of the first cell of Column A.
        When Place the cell cursor inside data range somewhere besides Column A
        When Cilck main menu 'Data -) Filter -) Standard Filter'
        Then the whole data range should be selected and highlighted, pop up 'Standard Filter' dialog.
        When Set the Filter criteria and Filter options in the 'Standard Filter' dialog,then Click 'OK' button.
        Then Data should be filtered as user-defined.
        When Click main menu 'Data -) Filter -) Advance Filter'
        Then Pop up 'Advance Filter' dialog.
        When Set the Advance Filter options in the 'Advance Filter' dialog, then Click 'OK' button.
        Then Standard Filter in step 5 should be removed, data range should be filtered as Special Filter.
        When Repeat Step 2 - Step 7 several times as different sequence for Auto Filter, Standard Filter and Advance Filter
        Then Ditto.
