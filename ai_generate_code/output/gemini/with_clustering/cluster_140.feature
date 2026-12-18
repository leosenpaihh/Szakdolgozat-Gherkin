# Cluster: 140
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 140
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-332_Support_1024ColumnsSC_-_Basic_Function_Check_-_Formula.html
Feature: Support 1024 Columns - Basic Function Check - Formula

Scenario: Verify the basic function of formula
Given a new spreadsheet
When I input some numbers to some cells
And I click main menu "Insert -> Function"
Then "Function Wizard" dialog would pop up
When I select a formula from the given function list, select previous data if need to use data as parameters, then apply the formula
Then result would be outputted
When I repeat above steps for different formulas
Then formulas work properly
When I save and close the file, then re-open it
Then formulas are preserved properly

