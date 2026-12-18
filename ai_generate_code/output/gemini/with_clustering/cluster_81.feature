# Cluster: 81
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Edit content of input fields in AOO Writer

Background:
Given I have started AOO Writer

Scenario Outline: Modify input fields directly in document text area
Given I open the Fields dialog via "<MenuPath>"
And I select the "<Tab>" tab
And I perform the field setup "<SetupAction>"
When I perform edit operations inside the input field "<EditAction>"
Then the result should be "<ExpectedResult>"

Examples:
| MenuPath | Tab | SetupAction | EditAction | ExpectedResult |
| Insert - Fields - Others | Variables | Select User Field Variables | insert text or delete text | Only text content shall be inserted into Input Fields |
| Insert - Fields - Others | Functions | Type help tip and click Insert | apply formatting | Applying formatting to text content |
| Insert - Fields - Others | Variables | Select User Field Variables | press ENTER key | Shall result into an insertion of a line break |
| Insert - Fields - Others | Functions | Type help tip and click Insert | Undo/Redo several times | Undo/Redo successfully |
| Insert - Fields - Others | Variables | Select User Field Variables | Save and Load document | Save and Load of documents containing Input Fields successfully |