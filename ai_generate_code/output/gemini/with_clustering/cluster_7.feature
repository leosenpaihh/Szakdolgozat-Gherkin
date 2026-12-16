# Cluster: 7
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Data Subtotals calculation and sorting options

Background:
Given the application is launched
And a new spreadsheet document is created
And the following data is inserted:
| Level | Code | No. | Team Name |
| BS | 20 | 4 | B Elle |
| OS | 20 | 6 | C Sweet |
| BS | 20 | 2 | A Chcomic |
| MS | 30 | 5 | A Ally |
| CS | 10 | 1 | A Joker |
| MS | 10 | 3 | B Kevin |

Scenario Outline: Calculate subtotals without column selection
Given I select the cell range with data
When I click Data Subtotals
And the Subtotal dialog appears with default Group by column
And I ensure no check boxes are checked in Calculate subtotals for
And I set Pre-sort area according to groups to <SortOption>
And I click OK
Then there are no subtotal results
And the data sorting status is <DataStatus>

Examples:
| SortOption | DataStatus |
| checked | sorted |
| unchecked | not sorted |

Scenario: Calculate subtotals with grouping and disabled pre-sort
Given I select the cell range with data
When I click Data Subtotals
And I select a column label in Group by
And I select a check box in Calculate subtotals for
And I select Sum in the Use function box
And I navigate to the Options tab
And I uncheck pre-sort area according to groups
And I click OK
Then the subtotal result is displayed correctly
And the data is grouped but not sorted