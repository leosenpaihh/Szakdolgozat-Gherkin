# Cluster: 82
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Text and Cell Properties Alignment

Background:
Given a new spreadsheet is created

Scenario Outline: Verify Shrink to fit cell size alignment properties
Given a cell contains text that does not display completely
When I enter the Format Cells dialog and activate the Alignment tab
And I toggle Shrink to fit cell size
Then the state should change between Checked and Unchecked
And clicking OK with <state> applies the shrink to fit property accordingly

Examples:
| state     |
| Checked   |
| Unchecked |

Scenario: Verify Don't care state for Shrink to fit cell size
Given a selected cell range with mixed shrink to fit states
When I enter the Format Cells dialog
Then the state of Shrink to fit cell size is Don't care
When I toggle Shrink to fit cell size
Then the state cycles through Checked, Unchecked, and Don't care
When I set the state to Don't care and click OK
Then the cells in the range keep their original states respectively

Scenario: Verify persistence of Shrink to fit settings
When I set Shrink to fit cell size to Unchecked and click OK
Then no cells in the range are shrank
When I set Shrink to fit cell size to Checked and click OK
Then all cells in the range are shrank
And undo and redo operations perform properly
And the file is saved, closed, and re-opened
Then the shrank states are preserved

Scenario Outline: Verify Asian layout mode alignment properties
Given I have enabled Asian language support in options
And I have selected cells with content
When I enter the Format Cells dialog and activate the Alignment tab
And I toggle Vertically stacked
Then the state changes between Checked and Unchecked
But Text degrees and Reference edge are disabled when Vertically stacked is Checked
When I set Vertically stacked to <state> and click OK
Then the texts display with the chosen Asian layout mode

Examples:
| state     |
| Checked   |
| Unchecked |

Scenario: Verify Asian layout mode states in range
Given a selection of multiple cells with different Asian layout modes
When I enter the Format Cells dialog
Then the state of Asian layout mode is Don't care
When I toggle Asian layout mode
Then the state cycles through Checked, Unchecked, and Don't care
When I set the state to Don't care and click OK
Then the cells in the range keep their original states respectively
And undo and redo operations perform properly
And the file is saved, closed, and re-opened
Then the Asian layout mode states are preserved