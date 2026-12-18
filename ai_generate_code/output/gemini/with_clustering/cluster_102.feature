# Cluster: 102
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Spreadsheet Sorting Operations

Background:
Given the application is launched
And a spreadsheet document is created

Scenario: Sort data with undo redo and persistence
Given data is entered into the document
When the sort dialog is opened
And "Sort by" item is selected with "Ascending" order
Then the data is sorted by the selected item ascending and case sensitively
And undo and redo operations work correctly
When focus is moved to another sheet and a cell range is selected
Then a named range is created
When focus is returned to original data
And "Sort by" item is selected with "Ascending" order
Then the data is sorted by the selected item ascending and case sensitively
And undo and redo operations work correctly
When the document is saved, closed, and reopened
Then the sort order is preserved

Scenario Outline: Multiple sort operations
Given data is entered into the document
When focus is set in the data range and Data Sort is clicked
Then the sort dialog appears
When "Sort by" item is selected with "Ascending" order
Then the data is sorted according to the setting
And undo and redo operations work correctly
When another data set is added to the same sheet
And focus is set in the new data range and Data Sort is clicked
Then the sort dialog appears
When "Sort by" item is selected with "Ascending" order
Then the data is sorted according to the setting
And undo and redo operations work correctly
<Verification>
When the document is saved, closed, and reopened
Then the sort result and settings are not lost

Examples:
| Verification |
| |
| And the latter sort parameter overwrites the prior sort parameter |