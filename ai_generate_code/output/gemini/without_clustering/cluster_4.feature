# Cluster: 4
# AI: GEMINI
# Tesztesetek száma: 6

# Source: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
Feature: Nested Table Copy Row to Inner Table

  Scenario: Copy row to inner table
    Given a new text document
    And a table is created with data and formatting
    When I select the rows and copy them
    And I insert an inner table into a cell
    And I select a cell in the inner table and paste
    Then the data is pasted into the cell
    But the data beyond the inner table column width is lost
    And the inner table does not add columns for the excess data
    When I perform an undo operation
    Then the action is reverted successfully
    When I perform a redo operation
    Then the action is restored successfully

# Source: AOOTest-691_Copy_column_to_another_table.html
Feature: Copy column to another table

Scenario: Copy and paste column content between tables of different sizes
Given a new text document is created
And a table is created with data and formatting
When I select a column and copy it
And I insert another table with fewer columns than the first
And I select a cell in the second table and paste
Then the data is pasted starting from the selected cell
And the data beyond the second table column boundaries is lost
And the second table does not add new columns to accommodate the extra data
And the undo and redo functionality works successfully

# Source: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
Feature: Nested Table - Copy column to inner table

  Scenario: Copy column from outer table to inner table
    Given a new text document is created
    And a table is created with data and formatting
    When a column is selected and copied
    And an inner table with fewer columns is inserted into a cell
    And a cell in the inner table is selected and the data is pasted
    Then the data is pasted into the cell
    And the data exceeding the inner table column count is lost
    And the inner table does not add columns for the excess data
    When the user performs an undo operation
    Then the action is reverted successfully
    When the user performs a redo operation
    Then the action is reapplied successfully

# Source: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
Feature: Nested Table Copy Column

Scenario: Copy column to another column in nested table
Given a new text document is created
And a table is created
And a nested table is created within a cell of the main table
And data is input into the nested table and formatted
When a column is selected in the inner table and copied
And the cursor is placed in the last cell of another row in the inner table
And the content is pasted
Then the data is pasted from the cell while data beyond the column is lost
And the inner table does not add a column but adds rows for copied data
When an undo and redo operation is performed
Then the undo and redo operation is successful
When the cursor is placed in the first cell of the last row in the inner table
And the content is pasted
Then the columns are pasted successfully
When an undo and redo operation is performed
Then the undo and redo operation is successful

# Source: AOOTest-692_Copy_row_to_another_table.html
Feature: Copy row to another table

  Scenario: Copy row from a table to another table with fewer columns
    Given a new text document is created
    And a table is created and populated with data and formatting
    When I select the row(s) and perform a copy operation
    And I insert another table with fewer columns than the first
    And I select a cell in the second table and perform a paste operation
    Then the data is pasted into the cell
    And the data beyond the available columns is lost
    And the table does not add columns to accommodate the extra data
    When I perform an undo operation
    Then the action is reverted successfully
    When I perform a redo operation
    Then the action is reapplied successfully

# Source: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
Feature: Nested Table - Copy row to other row

Background:
Given a new text document is opened
And a table is created
And another table is created within a cell of the first table
And some data is input into the inner table and formatted

Scenario: Copy and paste rows within a nested table
When I select rows in the inner table
And I copy the selected rows
And I place the cursor in the first cell of another row in the inner table
And I paste
Then the rows are pasted successfully
When I perform undo
Then the undo operation is successful
When I perform redo
Then the redo operation is successful

Scenario: Copy and paste to the last row of a nested table
Given I have copied rows from the inner table
When I place the cursor in the first cell of the last row in the inner table
And I paste
Then the rows are pasted successfully
When I perform undo
Then the undo operation is successful
When I perform redo
Then the redo operation is successful

Scenario: Copy and paste to a middle cell of a nested table
Given I have copied rows from the inner table
When I place the cursor in the middle cell in the inner table
And I paste
Then the data is pasted from the cell
And the data beyond the column are lost
And the inner table does not add a column for them
When I perform undo
Then the undo operation is successful

