# Cluster: 66
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-700_Nested_Table_-_Column_Width.html
Feature: Nested Table Column Width

Scenario: Modify column width of a nested table
Given a new text document is created
And a table is created
And another table is inserted into a cell of the first table
And some data is input into the inner table
When the user selects menu Table-AutoFit-Column Width
Then the Column width dialog pops up
When the user modifies the width and clicks OK
Then the width is set correctly

# Source: AOOTest-683_20121024_AutoFit_-_Column.html
Feature: AutoFit Optimal Column Width for Nested Tables

  Scenario: Verify Optimal Column Width adjustment for nested tables
    Given a new text document is created
    And a table is created
    And a second table is inserted into a cell of the first table
    And some data is input into the inner table with varying string lengths
    When the cursor is moved to the inner table
    And the column width is changed
    And the user selects menu Table, AutoFit, Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    And the Undo and Redo operations function successfully

