# Cluster: 149
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 149
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-698_Create_Table_with_Table_name.html
Feature: Create Table with Table Name

  Scenario: Create and verify table name property
    Given a new text document is created
    When I insert a table using the Table menu
    And I input "TestTable" in the Name input field in the Create Table dialog
    And I click the OK button
    Then the table is inserted into the document successfully
    When I open the Table Properties dialog
    And I switch to the Table tab
    Then the Name field should contain "TestTable"
    When I alter the name string to "UpdatedTable"
    And I click the OK button
    And I open the Table Properties dialog
    And I switch to the Table tab
    Then the Name field should contain "UpdatedTable"
    When I copy the table
    And I paste it into a new text document
    Then the paste operation is successful
    When I perform an undo and redo operation
    Then the undo and redo operations are successful

