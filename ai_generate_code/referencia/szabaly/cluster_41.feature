# Cluster: 41
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 41

# Source: AOOTest-321_Verify_function_and_Check_menu_Auto_Fill_-_Advance_Filter.html
    Scenario: AOOTest-321 Verify function and Check menu Auto Fill - Advance Filter
        Given Create a empty spreadsheet document
        When Input below data into range A1:C24
        When Sales
        When 1200
        When 1500
        When 1800
        When 1600
        When 1200
        When 1500
        When 1800
        When 1300
        Then Feb
