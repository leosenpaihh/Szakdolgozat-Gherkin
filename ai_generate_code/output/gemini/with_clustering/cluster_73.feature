# Cluster: 73
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 73
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-803_Verify_table_properties.html
Feature: Verify table properties

  Scenario: Create a table, modify its properties, copy and paste it, and verify all properties are correct
    Given I launch OO and create a new text document
    When I insert a table into the document and set its properties
    And I select the first row and click 'Table' in the context menu
    And I set 'Alignment' to 'Center' in the 'Table' tab
    And I set 'Break', 'Page', and 'After' options in the 'Text Flow' tab
    And I set border properties in the 'Borders' tab
    And I set the background to a graphic in the 'Background' tab
    And I click the 'OK' button
    Then the table properties should be set successfully
    When I perform undo and redo operations
    And I input characters into all the cells
    And I save and close the document
    And I reopen the document
    Then all table properties should be preserved
    When I copy and paste the table to another space
    Then a new table should be created with all properties identical to the first one

