# Cluster: 66
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-700_Nested_Table_-_Column_Width.html
Feature: Nested Table Column Width

  Scenario: AutoFit column width in a nested table
    Given the document "AOOTest-700_Nested_Table_-_Column_Width.html" is open
    When the user creates a new text document
    And creates a table, inserts another table in a cell, and inputs some data in the inner table
    And selects menu Table - AutoFit - Column Width
    Then the Column width dialog pops up
    When the user modifies the width and clicks OK
    Then the column width is set correctly
    And the importance is manual

# Source: AOOTest-683_20121024_AutoFit_-_Column.html
Feature: AutoFit Optimal Column Width for Inner Table

Scenario: Adjust inner table column width to optimal width and undo/redo
Given a new Text Document is open
When a table is created
And another table is inserted into a cell of the outer table
And data with strings of different lengths is input into the inner table
And the cursor is moved into the inner table
And the column width of the inner table is changed
And the menu Table - AutoFit - Optimal Column Width is selected
Then the column width is adjusted to match the contents of the cell
When Undo is performed
Then the column width reverts to its previous value
When Redo is performed
Then the optimal column width is applied again successfully

