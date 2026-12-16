# Cluster: 4
# AI: OPENAI
# Tesztesetek száma: 6

# Source: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html
Feature: Nested Table Copy Row Functionality

  Background:
    Given a text document is open
    And a table is created with data in the cells

  Scenario: Copy row to inner table
    When the user selects row(s) in the outer table and copies them
    And the user inserts another table in a cell of the outer table
    And the user selects a cell in the inner table and pastes
    Then the data is pasted into the inner table
    And the data beyond the inner table column is lost
    And the inner table does not add column for the lost data
    And the user can successfully undo the action
    And the user can successfully redo the action

# Source: AOOTest-691_Copy_column_to_another_table.html
Feature: Copy column to another table

  Background:
    Given a new text document is created
    And a table is created with data in the cells
    And the table is formatted

  Scenario: Copying a column from one table to another
    Given the column(s) in the table are selected
    When the column(s) are copied
    And another table is inserted with less columns than the first
    And a cell in the new table is selected
    And the copied column(s) are pasted
    Then the data should be pasted into the second table
    And the data beyond the second table column should be lost
    And the second table should not add columns for the lost data

  Scenario: Undo/Redo action
    When the undo or redo action is performed
    Then the action should be successful

# Source: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
Feature: Nested Table Copy Column Functionality

  Background:
    Given a text document is opened
    And a table is created with some data input and formatting applied

  Scenario: Copy column to inner table
    When I select column(s) in the outer table and copy
    And I insert another table in a cell of the outer table
    And I ensure the inner table column is less than the outer table
    And I select a cell in the inner table and paste
    Then the data is pasted into the inner table
    And the data beyond the inner table column is lost
    And the inner table does not add columns for the lost data

  Scenario: Undo/Redo after pasting
    When I perform the undo operation
    Then the paste action is successfully undone
    When I perform the redo operation
    Then the paste action is successfully redone

# Source: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
Feature: Nested Table Copy Functionality

  Background:
    Given the user is on the text document editor

  Scenario: Copy a column from an inner table and paste to another column
    When the user creates a table and an inner table within a cell
    And the user inputs data into the inner table
    And the user selects column(s) in the inner table and copies them
    And the user puts the cursor in the last cell of another row in the inner table and pastes
    Then the data should be pasted from the cell
    And the data beyond the column should be lost
    And the inner table should not add a column for them
    And the inner table should add rows for the copied data

  Scenario: Paste a column at the beginning of the last row in the inner table
    When the user puts the cursor in the first cell of the last row of the inner table and pastes
    Then these columns should be pasted successfully

  Scenario: Perform undo and redo actions
    When the user performs an undo action
    Then it should be successful
    When the user performs a redo action
    Then it should be successful

# Source: AOOTest-692_Copy_row_to_another_table.html
Feature: Copy Row to Another Table

  Background:
    Given a new text document
    And a table is created with data input in cells and formatted

  Scenario: Copy and paste a row from one table to another
    When I select row(s) and copy them
    And I insert another table with fewer columns than the first
    And I select a cell in the new table and paste
    Then the data is pasted into the cell
    And the data beyond the second column is lost
    And the table does not add columns for the lost data
    And I can successfully undo or redo the action

# Source: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
Feature: Nested Table Copy Row Functionality

  Background:
    Given a new text document is created
    And a table is created within the document
    And another table is created in a cell of the first table
    And some data is inputted in the inner table
    And the inner table is formatted

  Scenario: Copying and pasting rows in the inner table
    When I select row(s) in the inner table and copy them
    And I put the cursor in the first cell of another row in the inner table
    And I paste the copied rows
    Then the rows are pasted successfully

    When I undo the last action
    Then it should be successful

    When I put the cursor in the first cell of the last row in the inner table
    And I paste the copied rows
    Then the rows are pasted successfully

    When I undo the last action
    Then it should be successful

    When I put the cursor in the middle cell of the inner table
    And I paste the copied rows
    Then the data is pasted from the cell 
    And the data beyond the column is lost
    And the inner table does not add column for them

    When I undo the last action
    Then it should be successful

