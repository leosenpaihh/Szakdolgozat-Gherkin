# Csoport: 7
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Data Subtotals calculation and sorting options

Background:
Given the application is launched
And a new spreadsheet document is created
And the following data is inserted:
| Level | Code | No. | Team | Name |
| BS | 20 | 4 | B | Elle |
| OS | 20 | 6 | C | Sweet |
| BS | 20 | 2 | A | Chcomic |
| MS | 30 | 5 | A | Ally |
| CS | 10 | 1 | A | Joker |
| MS | 10 | 3 | B | Kevin |

Scenario: Calculate subtotals with no column selected for calculation
Given the user selects the cell range
When the user opens the Data Subtotals dialog
And the user ensures no check boxes are checked in Calculate subtotals for
And the user clicks OK
Then no subtotal results are displayed
And the data is sorted according to the Group by column
When the user presses Ctrl+Z
Then the operation is undone successfully
When the user opens the Data Subtotals dialog
And the user unchecks Pre-sort area according to groups on the Options tab
And the user clicks OK
Then no subtotal results are displayed
And the data remains unsorted

Scenario Outline: Calculate subtotals with specific grouping and sorting options
Given the user selects the cell range
When the user opens the Data Subtotals dialog
And the user selects <Group_By> in the Group by combo box
And the user selects <Subtotal_Column> in Calculate subtotals for
And the user selects Sum in the Use function box
And the user navigates to the Options tab
And the user unchecks Pre-sort area according to groups
And the user clicks OK
Then the subtotal result is displayed correctly
And the data is grouped but not sorted

Examples:
| Group_By | Subtotal_Column |
| Level | Code |
| Code | No. |
