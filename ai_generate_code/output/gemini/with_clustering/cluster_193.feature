# Cluster: 193
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 193
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-276_Extend_Text__Cell_Properties_Alignment_Text_degree.html
Feature: Extend Text Cell Properties Alignment Text degree

Background:
Given a new spreadsheet is created

Scenario: Verify text degree validation in Format Cells dialog
Given I input text into a cell and select the cell
And I open the Format Cells dialog at the Alignment tab page
When I type characters into the degrees field
Then characters are not accepted
When I type a whole number larger than 359 into the degrees field
Then the degrees value becomes 359
When I type a decimal between 0 and 359 into the degrees field
Then only the whole number is input
When I type a whole number between 0 and 359 into the degrees field
Then the value is input and the knob is updated
And I click the OK button
Then the specific degrees are applied to the text

Scenario Outline: Verify multiple degrees and Undo Redo functionality
Given I select a cell range covering the cell with degrees
When I check degrees in the Text and Cell Properties dialog
Then the degrees field is blank if there are multiple degree values
When I set a degrees value of <degree> and click OK
Then the specific degrees are applied to the selected texts
When I undo several times and redo several times
Then undo and redo perform properly
And I save and close the file
And I re-open the file
Then the file is saved properly

Examples:
| degree |
| 45     |
| 90     |
| 180    |

