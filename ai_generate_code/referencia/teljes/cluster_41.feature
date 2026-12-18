# Cluster: 41
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 41

# Source: AOOTest-321_Verify_function_and_Check_menu_Auto_Fill_-_Advance_Filter.html
    Scenario: AOOTest-321 Verify function and Check menu Auto Fill - Advance Filter
        Given Create a empty spreadsheet document
        Then The spreadsheet can be successfully created
        When Input below data into range A1:C24
        Then Month
        When Sales
        Then Jan
        When 1200
        Then Jan
        When 1500
        Then Jan
        When 1800
        Then Jan
        When 1600
        Then Jan
        When 1200
        Then Jan
        When 1500
        Then Jan
        When 1800
        Then Feb
        When 1300
        Then Feb
