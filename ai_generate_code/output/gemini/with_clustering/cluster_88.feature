# Cluster: 88
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Chart Wall Borders Tab Configuration

Background:
Given a new text document is open
And a 2D chart is inserted via Insert menu

Scenario Outline: Configure Chart Wall borders via context menu
Given the Chart Wall dialogue is open
When I select a border style "<style>"
And I select a border color "<color>"
And I set the border width "<width>"
And I set the transparency level "<transparency>"
Then the border preview should update according to the selections
When I click "<button>"
Then the border changes are "<expected_result>"
And undo and redo operations work correctly

Examples:
| style    | color | width | transparency | button | expected_result |
| Solid    | Red   | 1.00pt | 0%           | OK     | applied         |
| Dashed   | Blue  | 2.00pt | 50%          | OK     | applied         |
| Dotted   | Green | 0.50pt | 100%         | OK     | applied         |
| Solid    | Black | 3.00pt | 25%          | CANCEL | not applied     |
| Dashed   | Red   | 1.50pt | 75%          | CANCEL | not applied     |