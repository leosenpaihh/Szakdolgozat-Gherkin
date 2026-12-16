# Cluster: 2
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 2
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-719_Extend_Text__Cell_Properties_Alignment_Indent.html
Feature: Extend Text Cell Properties Alignment Indent

Background:
Given a new spreadsheet is created

Scenario Outline: Verify text cell alignment and indent properties
Given I input text into a cell and select the cell
When I enter the Text and Cell Properties dialog and activate the Alignment tab page
And I set horizontal alignment as <alignment>
Then the indent field should be <indent_state>
When I set the indent value to <indent_value>
And I click the OK button
Then the alignment and indent should be applied properly

Examples:
| alignment | indent_state | indent_value |
| Right     | disabled     | 0pt          |
| Left      | enabled      | 10pt         |
| Left      | enabled      | 990pt        |

Scenario: Verify alignment and indent for a cell range
Given I have a cell with text
When I select a cell range covering that cell
And I open the Text and Cell Properties dialog
Then the indent field should be disabled
When I set horizontal alignment to 'Left'
Then the indent field should be enabled
When I set the indent value to 50pt
And I click the OK button
Then the alignment and indent should be applied to all cells in the selected range

Scenario: Verify undo and redo functionality for indent properties
Given an indent value is applied to a cell
When I perform undo several times
And I perform redo several times
Then the undo and redo actions should perform properly

Scenario: Verify persistence of indent properties
Given I save and close the file
When I re-open the file
Then the applied indents should be saved properly

