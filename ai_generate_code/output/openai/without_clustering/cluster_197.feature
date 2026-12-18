# Cluster: 197
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
Feature: Core Function Filter

  Background: 
    Given a spreadsheet document is created

  Scenario: Copy result of standard filter
    When data is created in range A1:C24 with the following:
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Jan   | 1200  |
      | Jan   | 1500  |
    Then the result should be copied correctly

# Source: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
Feature: Core Function Filter

  Background:
    Given a spreadsheet document is created

  Scenario: Input data into spreadsheet
    When I input the following data into cells A1 to C24
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Feb   | 1500  |
      | Feb   | 1800  |

# Source: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html
Feature: Create an instant filter with VLOOKUP formula

  Background:
    Given a new spreadsheet document

  Scenario: Create an instant filter with VLOOKUP formula using sample data
    Given the following data in range A1:C24
      | Month | Sales | Value |
      | Jan   | 1200  | 1500  |
      | Jan   | 1800  |
    When I apply an instant filter using VLOOKUP formula
    Then the filter should display the correct values for Jan

