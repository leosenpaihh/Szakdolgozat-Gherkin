# Cluster: 4
# AI: DEEPSEEK
# Tesztesetek száma: 6

# Source: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
Feature: Nested Table Copy Row to Inner Table

Scenario: Copy row and paste into inner table
Given a new text document is created
And a table is created with data input in cells and formatted
When row or rows are selected and copied
And another table is inserted in a cell
And a cell in the inner table is selected and pasted
Then the data is pasted from the cell
And the data beyond the inner table column are lost
And the inner table does not add column for them
When undo and redo are performed
Then the operation is successful

# Source: AOOTest-691_Copy_column_to_another_table.html
Feature: Copy column to another table

Scenario: Copy a column from one table and paste into a smaller table
Given a new Text Document is created
And a table is created with data entered in cells and the table is formatted
When a column is selected and copied
And another table is inserted with fewer columns than the first table
And a cell is selected in the second table and paste is performed
Then the data is pasted starting from the selected cell
And the data beyond the second table column are lost
And the second table does not add column for them
When undo and redo are performed
Then undo and redo complete successfully

# Source: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
Feature: Nested table copy column to inner table

Scenario: Copy column data from outer table and paste into inner table cell
Given I create a new text document
And I create a table, input some data in cells, and format the table
When I select column(s) and copy
And I insert another table in a cell and make sure the column is less than the first
And I select a cell in the inner table and paste
Then the data is pasted from the cell
And the data beyond the inner table column are lost
And the inner table does not add column for them
When I undo and redo
Then the operation is successful

# Source: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
Feature: Nested Table - Copy column to other column

  Scenario: Copy column data to another row in an inner table
    Given New a Text Document
    And Create a table, create another table in a cell, input some data in inner table, and format the table
    When Select column(s) in inner table, copy
    And For inner table, put cursor in the last cell in another row, paste
    Then The data is pasted from the cell, the data beyond the column are lost, and the inner table does not add column for them. The table add rows for copied data
    When Undo/Redo
    Then Successfully
    When For inner table, put cursor in the first cell in the last row, paste
    Then These columns are pasted successfully
    When Undo/Redo
    Then Successfully
    And Manual
    And Importance:

# Source: AOOTest-692_Copy_row_to_another_table.html
Feature: Copy row to another table

  Scenario: Copy and paste a row into a table with fewer columns
    Given a new Text Document is created
    And a table is created with data in cells and formatted
    When row(s) are selected and copied
    And another table is inserted with fewer columns than the first
    And a cell is selected and pasted
    Then the data is pasted from the cell
    And the data beyond the second column are lost
    And the table does not add column for them
    When undo and redo are performed
    Then the operation is successful

# Source: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
Feature: Nested Table - Copy row to other row

Scenario: Copy and paste rows within a nested table
Given I create a new text document
And I create a table and create another table in a cell, input some data in the inner table, and format the table
When I select row(s) in the inner table and copy them
And I put the cursor in the first cell in another row in the inner table and paste
Then these rows are pasted successfully
When I undo and redo
Then it is successful
When I put the cursor in the first cell in the last row in the inner table and paste
Then these rows are pasted successfully
When I undo and redo
Then it is successful
When I put the cursor in a middle cell in the inner table and paste
Then the data is pasted from the cell, the data beyond the column are lost, and the inner table does not add column for them
When I undo and redo
Then it is successful

