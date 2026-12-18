# Cluster: 197
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
Feature: Standard Filter Copy Result

Scenario: Copy standard filter result to another location
  Given I create a spreadsheet document
  And I create the following data in range A1:C24
    | Month | Sales | Jan |
    | 1200  | Jan   |     |
    | 1500  | Jan   |     |
    | 1800  | Jan   |     |
    | 1600  | Jan   |     |
    | 1200  | Jan   |     |
    | 1500  | Jan   |     |
  When I apply a standard filter on the data
  And I enable the option to copy the filter result to another location
  Then the filtered result is copied to the specified destination

# Source: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
Feature: Core Function Filter Standard Filter Case Sensitive

  Scenario: AOOTest-323 Core Function Filter Standard Filter Case sensitive
    Given a spreadsheet document is created
    When the following data is input to range A1:C24
      | Month | Sales | Jan |
      | Jan   | 1200  | Jan |
      | Jan   | 1500  | Jan |
      | Jan   | 1800  | Jan |
      | Jan   | 1600  | Jan |
      | Jan   | 1200  | Jan |
      | Jan   | 1500  | Feb |
      | Jan   | 1800  | Feb |
    Then a standard filter is applied with case sensitivity enabled
    And the filtered results match the expected case-sensitive output

# Source: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html
Feature: Create an instant filter with VLOOK formula using the sample file

Scenario: Create an instant filter with VLOOK formula with the sample file
  Given a new spreadsheet document is created
  And the following data is input in range A1:C24
    | Month | Sales |
    | Jan   | 1200  |
    | Jan   | 1500  |
    | Jan   | 1800  |
  When an instant filter is created with a VLOOK formula
  Then the instant filter with the VLOOK formula is created successfully

