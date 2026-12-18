# Csoport: 197
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html

Feature: Spreadsheet standard filter functionality

  Background:
    Given a spreadsheet document is open

  Scenario Outline: Create spreadsheet with sample data
    When the user creates a spreadsheet document
    And enters the following data in range A1:C24
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Jan   | 1200  |
      | Jan   | 1500  |
    Then the data appears correctly in the spreadsheet

  Scenario: Copy standard filter result to another area
    Given a spreadsheet document with sales data in range A1:C24
    When the user applies a standard filter to the data
    And copies the filter result to another location
    Then the filtered result is copied successfully

  Scenario: Apply standard filter with case sensitivity
    Given a spreadsheet document with sales data in range A1:C24 including "Feb"
    When the user applies a standard filter with case sensitivity enabled
    Then the filter results respect the case sensitivity setting

  Scenario: Create instant filter with VLOOKUP formula
    Given a new spreadsheet document with sales data in range A1:C24
    When the user creates an instant filter with a VLOOKUP formula on the sample file
    Then the instant filter operates correctly using the formula
