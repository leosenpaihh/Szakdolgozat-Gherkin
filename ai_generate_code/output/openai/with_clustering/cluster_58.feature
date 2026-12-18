# Cluster: 58
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 58
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-717_Extend_Fill_Fill_series_AutoFill_Down_Single_column.html
Feature: Auto Fill Series Functionality

  Background:
    Given a new spreadsheet is created

  Scenario: Verify auto fill down for a single column
    When I select one cell, then choose "Edit -> Fill"
    Then the "Sequence..." menu item should be disabled

    When I select some cells in one row, then choose "Edit -> Fill -> Sequence..."
    Then the Fill Series dialog opens
    And fill direction Up and Down should be disabled

    When I set fill direction as Down
    Then the selected cells should be filled properly

    When I repeat the previous steps several times with different start values (numbers, dates, times)
    Then the filled series should be generated correctly

    When I undo several times, then redo several times
    Then undo and redo should perform properly

    When I save and close the file
    And I re-open the file
    Then the filled contents should be saved properly

