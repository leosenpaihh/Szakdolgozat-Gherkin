# Cluster: 72
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Number Format in Tables

Background:
Given a new text document is created
And a table is created with numbers in cells

Scenario Outline: Apply number formatting to table cells
When I open the Table Number Format dialog
And I change the Category to "<category>"
And I set options to "<decimal_places>", "<leading_zeroes>", "<negative_red>", and "<thousands_separator>"
And I click the OK button
Then the number format should be applied to the cell
And copying the cell to another table cell should keep the format
And the format change should support Undo and Redo

Examples:
| category | decimal_places | leading_zeroes | negative_red | thousands_separator |
| Number   | 5              | 4              | true         | true                |

Scenario: Apply currency formatting to table cells
When I open the Table Number Format dialog
And I change the Category to "Currency"
And I select a format
And I click the OK button
Then the currency format should be applied to the cell
And copying the cell to another table cell should keep the format
And the format change should support Undo and Redo