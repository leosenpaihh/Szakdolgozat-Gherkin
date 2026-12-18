# Cluster: 58
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 58
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-717_Extend_Fill_Fill_series_AutoFill_Down_Single_column.html
Feature: AutoFill Series functionality in spreadsheet

  Scenario: Verify AutoFill series behavior down a single column
    Given a new spreadsheet is created
    When the user selects one cell
    And the user navigates to Edit - Fill
    Then the Sequence menu item should be disabled

    When the user selects a range of cells in one row
    And the user navigates to Edit - Fill - Sequence
    Then the Fill Series dialog opens
    And the fill direction Up should be disabled
    And the fill direction Down should be disabled

    When the user sets the fill direction to Down
    Then the selected cells should be filled properly

    When the user repeats the sequence steps with different start values for numbers, dates, and times
    Then the cells should be filled properly

    When the user performs undo and redo several times
    Then the undo and redo operations should perform properly

    When the user saves and closes the file
    And the user re-opens the file
    Then the filled contents should be saved properly

