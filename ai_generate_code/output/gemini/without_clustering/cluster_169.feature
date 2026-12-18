# Cluster: 169
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-684_AutoFit_-_Row.html
Feature: AutoFit Row Height

  Scenario: Verify Optimal Row Height adjustment
    Given a new text document
    And a table is created with data of different string lengths
    When the user changes the row height
    And the user selects Table, AutoFit, Optimal Row Height
    Then the row height is adjusted to match the contents of the cell
    And the action can be undone and redone successfully

  Scenario: Verify Distribute Rows Equally
    Given a table with varied row heights
    When the user selects multiple rows
    And the user selects Table, AutoFit, Distribute Rows Equally
    Then the height of the selected rows is adjusted to match the height of the tallest row in the selection

# Source: AOOTest-682_AutoFit_-_Column.html
Feature: AutoFit Column

  Scenario: Optimal Column Width
    Given a new text document
    And a table with data of varying string lengths
    When I change the column width
    And I select Table then AutoFit then Optimal Column Width
    Then the column width is adjusted to match the cell contents
    And undo and redo operations are successful

  Scenario: Distribute Columns Evenly
    Given a table with varied column widths
    When I select multiple columns
    And I select Table then AutoFit then Distribute Columns Evenly
    Then the selected columns are adjusted to match the width of the widest column
    But the total width of the table does not exceed the width of the page

