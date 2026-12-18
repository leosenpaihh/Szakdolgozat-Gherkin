# Cluster: 140
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 140

# Source: AOOTest-332_Support_1024ColumnsSC_-_Basic_Function_Check_-_Formula.html
    Scenario: AOOTest-332 Support 1024ColumnsSC - Basic Function Check - Formula
        Given new a spreadsheet
        When input some numbers to some cells
        When click main menu 'Insert -) Function'
        Then 'Function Wizard' dialog would pop up
        When select a formula form the given function list, select previous data if need to use data as parameters, then apply the formula
        Then result would be out putted
        When repeat above steps for different formulas
        Then formulas work properly
        When save and close the file, then re-open it
        Then formulas are preserved properly
