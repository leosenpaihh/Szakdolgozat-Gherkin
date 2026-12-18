# Csoport: 197
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html

Feature: Spreadsheet Filtering Functionality

Scenario: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to
Given a new spreadsheet document
When I create the following data in range A1:C24:
| Header | Value |
| Month | Sales |
| Jan | 1200 |
| Jan | 1500 |
| Jan | 1800 |
| Jan | 1600 |
| Jan | 1200 |
| Jan | 1500 |
Then I should be able to perform a standard filter and copy the results to another location

Scenario: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive
Given a new spreadsheet document
When I input the following data to A1:C24:
| Header | Value |
| Month | Sales |
| Jan | 1200 |
| Jan | 1500 |
| Jan | 1800 |
| Jan | 1600 |
| Jan | 1200 |
| Jan | 1500 |
| Feb | 1800 |
Then I should be able to perform a case sensitive standard filter

Scenario: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file
Given a new spreadsheet document
When I input the following data in range A1:C24:
| Header | Value |
| Month | Sales |
| Jan | 1200 |
| Jan | 1500 |
| Jan | 1800 |
Then I should be able to create an instant filter with VLOOK formula
