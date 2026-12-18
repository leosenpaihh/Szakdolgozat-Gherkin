# Cluster: 67
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Table insertion and manipulation in AOO

  Background:
    Given AOO is open

  Scenario: Insert a table and verify persistence after saving and reopening
    When I insert a table with 5 rows and 4 columns
    Then the table is inserted successfully
    And the table row count is 5
    And the table column count is 4
    When I save the document as an odt file
    And I close and reopen the document
    Then the inserted table has 5 rows and 4 columns
    And I can close AOO successfully

  Scenario: Insert and delete table rows and columns
    When I insert a table with 5 rows and 4 columns
    Then the table is inserted successfully
    When I insert 2 rows and 4 columns
    Then 2 rows and 4 columns are inserted successfully
    And the row count changes to 7
    And the column count changes to 8
    When I delete 3 rows and 2 columns
    Then the rows and columns are deleted successfully
    And the row count changes to 4
    And the column count changes to 6
    And I can close AOO successfully