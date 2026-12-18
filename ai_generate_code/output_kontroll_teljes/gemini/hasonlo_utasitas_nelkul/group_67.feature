# Csoport: 67
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html

Feature: Table operations in AOO

  Scenario: Create and verify table
    Given I open AOO
    When I insert a table with 5 rows and 4 columns
    Then the table should be inserted successfully
    And the table row count should be 5
    And the table column count should be 4
    When I save the document as an ODT file
    And I close AOO
    And I reopen the ODT file
    Then the table should have 5 rows and 4 columns
    And I can close AOO successfully

  Scenario: Insert and delete table rows and columns
    Given I open AOO
    When I insert a table with 5 rows and 4 columns
    Then the table should be inserted successfully
    When I insert 2 rows and 4 columns
    Then 2 rows and 4 columns should be inserted successfully
    And the row count should be 7
    And the column count should be 8
    When I delete 3 rows and 2 columns
    Then I can delete rows and columns successfully
    And the row count should be 4
    And the column count should be 6
    And I can close AOO successfully
