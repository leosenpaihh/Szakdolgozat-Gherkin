# Csoport: 197
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html

Feature: Spreadsheet Filter Operations

Background:
Given a new spreadsheet document is created

Scenario Outline: Perform filtering operations on spreadsheet data
Given the following data is entered in range A1:C24:
| Column1 | Column2 |
| Month | <Value1> |
| Sales | <Value2> |
| 1200 | <Value3> |
| 1500 | <Value4> |
| 1800 | <Value5> |
When I apply the filter "<FilterType>"
Then the filter result should be consistent with the applied criteria

Examples:
| TestID | Value1 | Value2 | Value3 | Value4 | Value5 | FilterType |
| AOOTest-324 | Jan | Jan | Jan | Jan | Jan | Standard Filter Copy Result To |
| AOOTest-323 | Jan | Jan | Jan | Jan | Jan | Standard Filter Case Sensitive |
| AOOTest-325 | Jan | Jan | Jan | Jan | Jan | Instant Filter With VLOOK Formula |
