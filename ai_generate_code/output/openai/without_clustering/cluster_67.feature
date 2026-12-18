# Cluster: 67
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-90_Table-Create_table.html
Feature: Table Insertion in AOO

  Background:
    Given Open AOO

  Scenario: Test table can be inserted and verified
    When I insert a table with 5 rows and 4 columns
    Then the table can be inserted successfully
    And the table row count is 5
    And the table column count is 4
    When I save it as an ODT file
    And I close AOO
    Then I can close AOO successfully
    When I reopen AOO
    Then I can check the inserted table
    And the table row count is 5
    And the table column count is 4

# Source: AOOTest-91_Table-Insert_Delete_Row_Column.html
Feature: Test Table Row/Column Insertion and Deletion

  Background:
    Given Open AOO

  Scenario: Insert a table
    When I insert a table with 5 rows and 4 columns
    Then the table can be inserted successfully

  Scenario: Insert rows and columns
    When I insert 2 rows and 4 columns
    Then 2 rows and 4 columns can be inserted successfully
    And the row count changes to 7
    And the column count changes to 8

  Scenario: Delete rows and columns
    When I delete 3 rows and 2 columns
    Then I can delete rows and columns successfully
    And the row count changes to 4
    And the column count changes to 6

  Scenario: Close AOO
    When I close AOO
    Then I can close AOO successfully

