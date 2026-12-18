# Cluster: 117
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Data Subtotals Management

Background:
Given the application is launched
And a new spreadsheet document is created
And multiple data ranges are inserted in the sheet

Scenario: Delete subtotals on multiple ranges
Given subtotal calculations are performed on multiple data ranges in the sheet
When I select a range and use the Delete button in the Subtotals dialog
Then the subtotal result for that range is deleted correctly
And when I delete the subtotals on the remaining ranges
Then the subtotal results are deleted one by one
And the layered button bar on the left side disappears

Scenario Outline: Perform subtotals on multiple data ranges
Given I select a data range
When I navigate to Data and click Subtotals
And I apply the subtotal calculation
Then the subtotal result is displayed in hierarchy according to the specified option
And the layered bar on the left side is shown correctly

Examples:
| Action |
| Apply subtotal to first range |
| Apply subtotal to another range |
| Repeat subtotal application for remaining ranges |