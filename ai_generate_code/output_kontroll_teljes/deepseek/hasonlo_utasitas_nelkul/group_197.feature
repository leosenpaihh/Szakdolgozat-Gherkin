# Csoport: 197
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html

Feature: Core Function Filter Standard Filter

Scenario: AOOTest-324 CoreFunctionFilter-Standard_Filter_Copy_result_to
Given a spreadsheet document is created
And the following data is entered in range A1:C24
| Month | Sales | Jan |
| 1200  | Jan   |     |
| 1500  | Jan   |     |
| 1800  | Jan   |     |
| 1600  | Jan   |     |
| 1200  | Jan   |     |
| 1500  | Jan   |     |
When the standard filter is applied with copy result to option
Then the filtered results are copied to the specified location

Scenario: AOOTest-323 CoreFunctionFilter-Standard_Filter_Case_sensitive
Given a spreadsheet document is created
And the following data is entered in range A1:C24
| Month | Sales | Jan |
| 1200  | Jan   |     |
| 1500  | Jan   |     |
| 1800  | Jan   |     |
| 1600  | Jan   |     |
| 1200  | Jan   |     |
| 1500  | Jan   |     |
| 1800  | Feb   |     |
When the standard filter is applied with case sensitive option
Then the filtered results respect case sensitivity

Scenario: AOOTest-325 create an instant filter with VLOOK formula with the sample file
Given a new spreadsheet document is created
And the following data is entered in range A1:C24
| Month | Sales | Jan |
| 1200  | Jan   |     |
| 1500  | Jan   |     |
| 1800  | Jan   |     |
When an instant filter is created with a VLOOK formula using the sample file
Then the instant filter with VLOOK formula works correctly
