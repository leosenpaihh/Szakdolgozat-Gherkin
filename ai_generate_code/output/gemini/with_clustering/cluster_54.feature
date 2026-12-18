# Cluster: 54
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Spreadsheet sheet management

Background:
Given a new Spreadsheet document is created

Scenario Outline: Manage spreadsheet sheets
When I rename the sheet to "<sheet_name>"
And I save the document
And I reopen the document
Then the sheet name should be "<sheet_name>"

Examples:
| sheet_name |
| Sheet2     |
| NewName    |

Scenario: Remove a sheet from Spreadsheet document
Given a new Spreadsheet document is created
And I select a sheet and rename it to "TestSheet"
And I save the document
When I remove the sheet
And I save the document
Then the document should save successfully
And the sheet should no longer exist upon reopening the document