# Cluster: 67
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-90_Table-Create_table.html
Feature: Create and verify table in AOO

  Scenario: Test table can be inserted, saved as ODT, closed, and reopened
    Given Open AOO
    When Insert a table with 5 rows and 4 columns
    Then table can be inserted successfully
    And save the file as an ODT file
    And close AOO
    And reopen the file
    Then table row count is 5
    And column count is 4
    And Can close AOO successflly

# Source: AOOTest-91_Table-Insert_Delete_Row_Column.html
Feature: Table row and column management in AOO

  Background:
    Given I open AOO

  Scenario: Test table row/column can be inserted and deleted
    Given I insert a table with 5 rows and 4 columns
    Then the table should be inserted successfully
    When I insert 2 rows and 4 columns
    Then 2 rows and 4 columns should be inserted successfully
    And the row count should be 7
    And the column count should be 8
    When I delete 3 rows and 2 columns
    Then I should be able to delete rows and columns successfully
    And the row count should be 4
    And the column count should be 6
    And I close AOO successfully

