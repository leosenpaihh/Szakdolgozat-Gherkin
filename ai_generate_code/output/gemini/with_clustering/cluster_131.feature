# Cluster: 131
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 131
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-368_Data-Subtotals_Options_Include_format.html
Feature: Data Subtotals Include format option

Background:
Given Apache OpenOffice is installed
And "AOO_Calc_Subtotal_Formatted_YuZhen.ods" sample spreadsheet is open

Scenario: Verify subtotal calculation with Include format unchecked
Given the user selects the cell range in column C
When the user clicks "Data" then "Subtotals"
And selects "Data" in the "Group by" combo box
And selects "Data" in the "Calculate subtotals for" box
And selects the function "Count"
And ensures the "Include format" check box in the "Options" tab is unchecked
And clicks "OK"
Then the subtotal result is displayed such that cell formats do not move with their original values

Scenario: Verify subtotal calculation with Include format checked
Given the user has performed an undo operation to return to original state
When the user clicks "Data" then "Subtotals"
And selects "Data" in the "Group by" combo box
And selects "Data" in the "Calculate subtotals for" box
And selects the function "Count"
And checks the "Include format" check box in the "Options" tab
And clicks "OK"
Then the subtotal result is displayed such that cell formats move with their original values

