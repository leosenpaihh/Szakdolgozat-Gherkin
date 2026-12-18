# Csoport: 129
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html

Feature: Spreadsheet Auto Filter functionality

Background:
Given I have created a spreadsheet document

Scenario Outline: Apply Auto Filter with standard and custom options
Given I input a list of "<count>" numbers in a column with a label in the first cell
And I select the data range
And I select "Insert -) Chart"
When I click the menu "Data -) Filter -) Auto Filter"
Then a small icon button is added at the top right corner of the first cell
When I click the icon button and select "<filter_option>"
Then the data should be filtered according to "<filter_option>"

Examples:
| count | filter_option |
| 10    | Standard Filter |
| 10    | Specific Data |
| 20    | Top 10          |

Scenario Outline: Apply Auto Filter without chart
Given I input a list of "<count>" numbers in a column with a label in the first cell
And I select the data range
When I click the menu "Data -) Filter -) Auto Filter"
Then a small icon button is added at the top right corner of the first cell
When I click the icon button and select "<filter_option>"
Then the data should be filtered according to "<filter_option>"

Examples:
| count | filter_option |
| 10    | Specific Data |
| 20    | Top 10          |
