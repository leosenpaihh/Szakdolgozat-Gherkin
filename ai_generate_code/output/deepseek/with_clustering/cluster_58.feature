# Cluster: 58
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 58
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-717_Extend_Fill_Fill_series_AutoFill_Down_Single_column.html
Feature: Verify automatically fill works properly for fill series auto fill down in a single column

  Scenario: Verify fill series auto fill down functionality
    Given a new spreadsheet is created
    When I select one cell and choose 'Edit -> Fill'
    Then the Sequence... menu item should be disabled
    When I select some cells in one row and choose 'Edit -> Fill -> Sequence...'
    Then the Fill Series dialog opens and fill direction Up and Down should be disabled
    When I set fill direction as Down
    Then selected cells should be filled properly
    When I repeat the fill steps several times with different start values including numbers dates and times
    Then the selected cells should be filled properly each time
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then filled contents should be saved properly

