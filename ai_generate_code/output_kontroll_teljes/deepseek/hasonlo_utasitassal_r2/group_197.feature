# Csoport: 197
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html

Feature: Core Function Filter Standard Filter

  Scenario: Copy filter result to another location
    Given a spreadsheet document is created
    And the following data is entered in range A1:C24:
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Jan   | 1200  |
      | Jan   | 1500  |
    When a standard filter is applied with the option to copy results
    Then the filtered results are copied to the specified destination

  Scenario: Standard filter with case sensitivity
    Given a spreadsheet document is created
    And the following data is entered in range A1:C24:
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Feb   | 1800  |
    When a standard filter is applied with case sensitivity enabled
    Then the filtered results respect case sensitivity

  Scenario: Create instant filter with VLOOKUP formula using sample file
    Given a new spreadsheet document is created
    And the following data is entered in range A1:C24:
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
    When an instant filter is created with a VLOOKUP formula
    Then the instant filter works correctly with the sample file
