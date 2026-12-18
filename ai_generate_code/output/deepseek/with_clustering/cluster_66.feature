# Cluster: 66
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Table Column Width Adjustment

  Scenario: Adjust column width for nested table using AutoFit Column Width
    Given a new text document is created
    When a table is created and another table is inserted into a cell
    And some data is entered into the inner table
    And the menu option Table -> AutoFit -> Column Width is selected
    Then the Column width dialog should pop up
    When the width is modified and OK is clicked
    Then the column width should be set correctly

  Scenario: AutoFit optimal column width for nested table with varying content lengths
    Given a new text document is created
    When a table is created and another table is inserted into a cell
    And some data with different string lengths is entered into the inner table
    And the cursor is moved to the inner table
    And the column width is changed
    And the menu option Table -> AutoFit -> Optimal Column Width is selected
    Then the column width should be adjusted to match the contents of the cell
    When undo and redo are performed
    Then the operation should complete successfully