# Cluster: 67
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-90_Table-Create_table.html
Feature: Table Creation in AOO

  Scenario: Insert a table, save as ODT, close and reopen
    Given AOO is open
    When the user inserts a table with 5 rows and 4 columns
    Then the table can be inserted successfully
    And the table row count is 5 and column count is 4
    When the user saves the document as an ODT file
    And the user closes AOO
    Then AOO can be closed successfully
    When the user reopens the ODT file in AOO
    Then the inserted table is present
    And the table row count is 5 and column count is 4

# Source: AOOTest-91_Table-Insert_Delete_Row_Column.html
Feature: Table Insert Delete Row Column

  Scenario: Test table row and column can be inserted and deleted
    Given Open AOO
    When Insert a table: 5 rows, 4 columns
    Then table can be inserted successfully
    When Insert 2 rows, and 4 columns
    Then 2 rows and 4 columns can be inserted successfully, and row count change to 7, column count change to 8
    When Delete 3 rows and 2 columns
    Then can delete row and column successfully, and row count change to 4, column count change to 6
    When Close AOO
    Then Can close AOO successfully

