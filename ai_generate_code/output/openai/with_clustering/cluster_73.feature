# Cluster: 73
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 73
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-803_Verify_table_properties.html
Feature: Verify table properties

  Background:
    Given the application is launched
    And a new text document is created

  Scenario: Modify table properties and verify
    When I insert a table into the document and set table properties
    Then the table is created successfully
    When I select the first row and right click, then click 'Table' in the context menu
    Then the 'Table format' dialog pops up
    When I check 'Alignment) Center' option in the 'Table' tab
    Then the modification is successful
    When I check 'Break' * 'Page' * 'After' options in the 'Text Flow' tab
    Then the modification is successful
    When I set border properties in the 'Borders' tab
    Then the modification is successful
    When I change background to Graphic and select a graphic via 'Browse' button
    Then the modification is successful
    When I click 'OK' button
    Then table properties are set successfully
    When I undo then redo
    Then the undo of modifying table properties is successful
    When I input some characters into all the cells
    And I save and close the document
    Then the document is saved and closed
    When I reopen the document and check
    Then the document is opened and all properties are saved successfully
    When I select the table, copy and paste it to another space
    Then a new table is created with all properties the same as the first one

