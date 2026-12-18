# Csoport: 14
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-363_Data-Subtotals_Function_Sum.html
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html

Feature: Data Subtotals Functionality

Background:
Given the application is launched
And a new spreadsheet document is created
And the following data is inserted for subtotals:
| Level Code | No. | Team Name |
| BS 20 | 4 | B Elle |
| BS 20 | 6 | C Sweet |
| BS 20 | 2 | A Chcomic |
| CS 30 | 5 | A Ally |
| MS 10 | 1 | A Joker |
| MS 10 | 3 | B Kevin |

Scenario Outline: Calculate subtotals using various functions
Given the cell range for subtotals is selected with the first row as column labels
When the user clicks "Data -> Subtotals"
Then the "Subtotal" dialog appears with the current tab page as "1st Group"
And the "Group by" combo box defaults to the first column label
When the user selects "<group_by>" in the "Group by" combo box
And selects "<column>" in the "Calculate subtotals for" box
And selects "<function>" in the "Use function" box
And clicks "OK"
Then the subtotal result is displayed in hierarchy according to the 1st group option specified
When the user clicks the cell containing the subtotal result
Then the formula bar shows "<formula>"

Examples:
| group_by | column | function | formula |
| Level Code | No. | StDevP(population) | =SUBTOTAL(8,...) |
| Level Code | No. | Sum | =SUBTOTAL(9,...) |
| Level Code | No. | Product | =SUBTOTAL(6,...) |
| Level Code | No. | Min | =SUBTOTAL(5,...) |
| Level Code | No. | Var(sample) | =SUBTOTAL(10,...) |
| Level Code | No. | Max | =SUBTOTAL(4,...) |
| Level Code | No. | Count(numbers only) | =SUBTOTAL(2,...) |
| Level Code | No. | Average | =SUBTOTAL(1,...) |

Scenario: No column selected for Group by
Given the cell range for subtotals is selected with the first row as column labels
When the user clicks "Data -> Subtotals"
Then the "Subtotal" dialog appears with the current tab page as "1st Group"
And the "Group by" combo box defaults to the first column label
When the user selects "-none-" in the "Group by" combo box on each tab page
And ensures no check box is checked in the "Calculate subtotals for" box on "1st Group", "2nd Group", and "3rd Group" tab pages
And clicks "OK"
Then no subtotal result is displayed
