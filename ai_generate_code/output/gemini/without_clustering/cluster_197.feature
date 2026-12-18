# Cluster: 197
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
Feature: Core Function Filter Standard Filter Copy Result To

  Scenario: Copy standard filter results to a different location
    Given a spreadsheet document is created
    And the following data is entered into range A1:C24:
      | Month | Sales | Jan  |
      | Jan   | 1200  | 1500 |
      | 1800  | 1600  | 1200 |
      | 1500  | Jan   |      |
    When a standard filter is applied to the data
    And the filter results are copied to a new location
    Then the copied data should match the filtered criteria

# Source: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
Feature: Core Function Filter Standard Filter Case Sensitive

Scenario: Filter data with case sensitivity
Given a new spreadsheet document is created
When the following data is input into the range A1:C24
| Month | Sales |
| Jan | 1200 |
| Jan | 1500 |
| Jan | 1800 |
| Jan | 1600 |
| Jan | 1200 |
| Jan | 1500 |
| Feb | 1800 |
Then the spreadsheet should contain the provided dataset within the specified range

# Source: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html
Feature: Create an instant filter with VLOOK formula

  Scenario: Create an instant filter with VLOOK formula using sample file
    Given a new spreadsheet document is created
    When I input the following data into the range A1:C24:
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
    Then I apply an instant filter to the dataset
    And I verify that the VLOOK formula functions correctly with the sample file

