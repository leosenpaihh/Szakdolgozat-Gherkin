# Cluster: 185
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 185
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-711_Extend_Cell_Create_Cell_Basic_Entire_row.html
Feature: Cell Creation in Spreadsheet

  Background: 
    Given a new spreadsheet is created

  Scenario: Creating new cells in an entire row
    When I input some data into a range
    And I focus on one cell in the range
    Then data are input

    When I create new cells
    Then the Create Cells dialog prompts

    When I select 'Entire row' and click OK button
    Then an empty row is inserted

    When I input some data into a range
    And I select some cells in the range
    Then data are input and cell range is selected

    When I repeat the steps to create new cells
    Then M empty rows are inserted

    When I undo several times
    And I redo several times
    Then undo and redo should perform properly

