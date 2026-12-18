# Cluster: 140
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 140
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-332_Support_1024ColumnsSC_-_Basic_Function_Check_-_Formula.html
Feature: Basic Function Check for Formulas in Spreadsheet

  Background:
    Given a new spreadsheet is created

  Scenario: Verify basic functions of formulas
    When input some numbers to some cells
    And click main menu 'Insert -) Function'
    Then 'Function Wizard' dialog would pop up
    When select a formula from the given function list
    And select previous data if need to use data as parameters
    And apply the formula
    Then result would be outputted
    When repeat the above steps for different formulas
    Then formulas work properly
    When save and close the file, then re-open it
    Then formulas are preserved properly

