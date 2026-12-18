# Cluster: 84
# AI: GEMINI
# Tesztesetek száma: 5

Feature: Drag and move data via row and column headers

Background:
Given I have launched the application and created a spreadsheet document
And I have input data into the cells

Scenario Outline: Drag and move rows or columns with properties
Given I have applied <property_type> to the cells
When I drag and move <selection_type> to another position
Then the selected <selection_type> should be moved to the position correctly
When I perform an undo action
Then the move operation should be undone successfully
When I perform a redo action
Then the move operation should be redone successfully

Examples:
| property_type | selection_type |
| Comments | row or column |
| Comments | several rows or columns |
| Format | row or column |
| Format | several rows or columns |
| Validity | row or column |
| Validity | several rows or columns |
| Hyperlink | row or column |
| Hyperlink | several rows or columns |
| Formula | row or column |
| Formula | several rows or columns |