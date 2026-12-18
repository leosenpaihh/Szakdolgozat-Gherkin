# Cluster: 179
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 179

# Source: AOOTest-315_The_status_menu_and_toolbar_icon_Auto_Filter_Do_Remove.html
    Scenario: AOOTest-315 The status menu and toolbar icon Auto Filter Do Remove
        Given Mew a SC.
        When Input a list of numbers in a column and a label in the first cell of the data range, Then select all of them.
        When Check the status the menu 'Data -) Filter -) Auto Filter' and toolbar icon 'Auto Filter' without filtered data
        Then The item in main menu should not be ticked and the toolbar icon should not be activated/circled by blue rectangle.
        When Click main menu 'Data -) Filter -) Auto Filter' or Click toolbar button 'Auto Filter'
        Then Filter icon button should be added at the top right corner of the first cell of the list
        When Check the status the menu 'Data -) Filter -) Auto Filter' and toolbar icon 'Auto Filter' with filtered data
        Then The item in main menu should be ticked and the toolbar icon should be activated/circled by blue rectangle.
