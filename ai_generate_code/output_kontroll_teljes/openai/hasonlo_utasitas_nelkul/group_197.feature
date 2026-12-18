# Csoport: 197
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html

Feature: Spreadsheet Document Functionality

  Background:
    Given a spreadsheet document is created

  Scenario: Copy result to filter
    When the following data is added to range A1:C24
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Jan   | 1200  |
      | Jan   | 1500  |
    Then the result should be copied

  Scenario: Case sensitive filter
    When the following data is added to range A1:C24
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Feb   | 1800  |
    Then the case sensitive filter should be applied

  Scenario: Create instant filter with VLOOK formula
    When the following data is added to range A1:C24
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
    Then an instant filter with VLOOK formula should be created
