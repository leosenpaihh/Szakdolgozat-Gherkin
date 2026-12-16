# Cluster: 99
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 99

# Source: AOOTest-314_Support_CoreFunction_Only_one_filter_exist_in_one_sheet.html
    Scenario: AOOTest-314 Support CoreFunction Only one filter exist in one sheet
        Given Launch application and open sample file
        When Instant Filer one column, say : Column A
        When Place the cell cursor inside data range somewhere besides Column A
        When Cilck main menu 'Data -) Filter -) Standard Filter'
        When Set the Filter criteria and Filter options in the 'Standard Filter' dialog,then Click 'OK' button.
        When Click main menu 'Data -) Filter -) Advance Filter'
        When Set the Advance Filter options in the 'Advance Filter' dialog, then Click 'OK' button.
        When Repeat Step 2 - Step 7 several times as different sequence for Auto Filter, Standard Filter and Advance Filter
        Then Ditto.
