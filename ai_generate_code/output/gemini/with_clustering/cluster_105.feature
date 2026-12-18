# Cluster: 105
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 105
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-374_Data-Subtotals_UIOptionsDefault_Status.html
Feature: Data Subtotals UI Options Default Status

Background:
Given the application is launched
And a new spreadsheet document is created
And the following data is inserted into the spreadsheet:
| Level | Code | No. | Team | Name |
| BS | 20 | 4 | B | Elle |
| MS | 10 | 1 | A | Joker |
| MS | 10 | 3 | B | Kevin |

Scenario: Verify default status of Subtotals UI Options
When the user selects the data range
And the user selects 'Data' then 'Subtotals'
Then the 'Subtotals' dialog appears
When the user shifts to the 'Options' tab
Then the 'Pre-sort area according to groups' check box should be checked
And the 'Group by' check boxes should be unchecked
And the 'Ascending' radio button under 'Sort' should be checked
And the 'Include formats' check box should be unchecked
And the 'Custom sort order' check box should be unchecked
And the 'Custom sort order' drop-down list should be disabled

