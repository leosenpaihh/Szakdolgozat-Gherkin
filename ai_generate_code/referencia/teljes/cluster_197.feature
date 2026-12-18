# Cluster: 197
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 197

# Source: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
    Scenario: AOOTest-324 CoreFunctionFilter-Standard Filter Copy result to
        Given Create a spreadsheet document then create below data in range A1:C24.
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

# Source: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
    Scenario: AOOTest-323 CoreFunctionFilter-Standard Filter Case sensitive
        Given Create a spreadsheet document then input below data to A1:C24.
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

# Source: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html
    Scenario: AOOTest-325 create an instant filter with VLOOK formula with the sample file
        Given Create a new spreadsheet document and input below data in range A1:C24
        Then Month
        When Sales
        Then Jan
        When 1200
        Then Jan
        When 1500
        Then Jan
        When 1800
        Then Jan
