# Csoport: 197
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html

Feature: Spreadsheet Filtering Functionality

Background:
Given a new spreadsheet document is created

Scenario Outline: Filter data in spreadsheet
When I input the following data into range A1:C24:
| Column1 | Column2 |
| Month | <Month> |
| Sales | <Sales> |
| 1200 | <Val1> |
| 1500 | <Val2> |
| 1800 | <Val3> |
| 1600 | <Val4> |
| 1200 | <Val5> |
| 1500 | <Val6> |
Then I perform the filter operation <Operation>

Examples:
| Operation | Month | Sales | Val1 | Val2 | Val3 | Val4 | Val5 | Val6 |
| Standard_Filter_Copy_result_to | Jan | Jan | Jan | Jan | Jan | Jan | Jan | Jan |
| Standard_Filter_Case_sensitive | Jan | Jan | Jan | Jan | Jan | Jan | Jan | Jan |

Scenario: Filter with VLOOK formula
Given a new spreadsheet document is created
When I input the following data into range A1:C24:
| Column1 | Column2 |
| Month | Jan |
| Sales | Jan |
| 1200 | Jan |
| 1500 | Jan |
| 1800 | Jan |
Then I create an instant filter with VLOOK formula
