# Cluster: 185
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 185
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-711_Extend_Cell_Create_Cell_Basic_Entire_row.html
Feature: Create new cells - entire row

  Scenario: Verify that new cells can be created properly for entire row
    Given a spreadsheet application is available
    When I create a new spreadsheet
    Then a new spreadsheet is created
    When I input some data into a range and focus on one cell in the range
    Then the data are input
    When I create new cells
    Then the Create Cells dialog prompts
    When I select Entire row and click the OK button
    Then an empty row is inserted
    When I input some data into a range and select an m-row by n-column range of cells
    Then the data are input and the cell range is selected
    When I repeat the create new cells steps to create new cells
    Then M empty rows are inserted
    When I undo several times and then redo several times
    Then undo and redo should perform properly

