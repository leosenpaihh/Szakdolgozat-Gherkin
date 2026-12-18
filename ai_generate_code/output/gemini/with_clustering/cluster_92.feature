# Cluster: 92
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Drag and move data from row and column headers

Background:
Given I have launched the application and created a spreadsheet document
And I have input data into the cells

Scenario Outline: Drag and move data results in correct chart updates
Given I have created a chart from the selected data
When I drag and move rows or columns to a position <location> the data range
Then the selected rows or columns are moved to the position correctly
And the chart is updated correctly

Examples:
| location |
| inside |
| inside |
| outside |

Scenario Outline: Drag and move data preserves conditional formatting
Given I have created custom styles
And I have applied conditional formatting to the data using these styles
When I drag and move rows or columns with the format to a position <location> the range applied with conditional formatting
Then the selected rows or columns are moved to the position correctly

Examples:
| location |
| inside |
| outside |

Scenario Outline: Drag and move data impacts Pivot table correctly
Given I have created a Pivot table from the selected data
When I drag and move rows or columns to the position <location>
And I refresh the Pivot table
Then the selected rows or columns are moved to the position correctly
And the Pivot table is <status>

Examples:
| location                      | status                                        |
| inside the Pivot table        | refreshed and not affected                    |
| the data used for Pivot table | refreshed and updated with new inserted data  |