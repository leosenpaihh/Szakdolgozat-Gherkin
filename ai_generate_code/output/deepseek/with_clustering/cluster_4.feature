# Cluster: 4
# AI: DEEPSEEK
# Tesztesetek száma: 6

Feature: Copy and paste table content in text documents

  Background:
    Given a new text document is created
    And a table is created with data in cells and formatted

  Scenario Outline: Copy rows or columns to another table with insufficient columns
    Given a second table is inserted with fewer columns than the source table
    When I select <selection> from the first table and copy
    And I select a cell in the second table and paste
    Then the data is pasted from the cell
    And the data beyond the second table columns is lost
    And the second table does not add columns for them
    And undo and redo work successfully

    Examples:
      | selection |
      | row(s)    |
      | column(s) |

  Scenario Outline: Copy rows or columns to an inner table with insufficient columns
    Given another table is inserted inside a cell of the first table
    When I select <selection> from the outer table and copy
    And I select a cell in the inner table and paste
    Then the data is pasted from the cell
    And the data beyond the inner table columns is lost
    And the inner table does not add columns for them
    And undo and redo work successfully

    Examples:
      | selection |
      | row(s)    |
      | column(s) |

  Scenario: Copy column to another column in an inner table
    Given another table is inserted inside a cell of the first table
    And the inner table is populated and formatted
    When I select column(s) in the inner table and copy
    And I place the cursor in the last cell of another row in the inner table and paste
    Then the data is pasted from the cell
    And the data beyond the column is lost
    And the inner table does not add columns for them
    And the inner table adds rows for the copied data
    And undo and redo work successfully
    When I place the cursor in the first cell of the last row in the inner table and paste
    Then the columns are pasted successfully
    And undo and redo work successfully

  Scenario: Copy row to another row in an inner table
    Given another table is inserted inside a cell of the first table
    And the inner table is populated and formatted
    When I select row(s) in the inner table and copy
    And I place the cursor in the first cell of another row in the inner table and paste
    Then the rows are pasted successfully
    And undo and redo work successfully
    When I place the cursor in the first cell of the last row in the inner table and paste
    Then the rows are pasted successfully
    And undo and redo work successfully
    When I place the cursor in a middle cell in the inner table and paste
    Then the data is pasted from the cell
    And the data beyond the column is lost
    And the inner table does not add columns for them
    And undo and redo work successfully