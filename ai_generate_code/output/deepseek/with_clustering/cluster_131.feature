# Cluster: 131
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 131
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-368_Data-Subtotals_Options_Include_format.html
Feature: Subtotals Options Include Format

Scenario: Verify subtotals with Include format unchecked and checked
Given Apache OpenOffice is installed
When I open sample spreadsheet AOO_Calc_Subtotal_Formatted_YuZhen.ods
Then the file opens successfully in AOO
When I select the cell range that I want to calculate subtotals for by clicking on column C
Then column C should be highlighted
When I click Data then Subtotals
Then the Subtotals dialog appears and the current tab page is 1st Group
When I select Data in the Group by combo box
Then Data should be highlighted
When I select Data in the Calculate subtotals for box
Then Data should be selected
When I select Count in the Use function box
Then Count should be highlighted
When I ensure the Include format check box is unchecked in the Options tab page
And I click OK
Then the subtotal result is displayed in hierarchy according to the 1st group option specified with cell formats not moved with their original values and new values inheriting the format of the cell they move into
When I press Ctrl+Z to undo subtotal
Then the worksheet is returned to its original state
When I repeat steps of selecting column C, opening Subtotals dialog, selecting Data as Group by, selecting Data for Calculate subtotals for, and selecting Count as Use function
And I check the Include format check box in the Options tab page
And I click OK
Then the subtotal result is displayed in hierarchy according to the 1st group option specified with cell formats moved along with their original values

