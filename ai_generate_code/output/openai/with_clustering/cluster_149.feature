# Cluster: 149
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 149
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-698_Create_Table_with_Table_name.html
Feature: Create and Manage Table in Document

  Background:
    Given a document is open

  Scenario: Insert a table with a specified name
    When I insert a table via menu 'Table-)Insert-)Table' or shortcut 'Ctrl+F12'
    Then 'Create Table' dialog pops up

    When I input "New a Text Document" in the Name input field and click OK button
    Then 'Create Table' dialog closed and the table was inserted into the document successfully

    When I open the Table Properties dialog by 'Table-)Table Properties...'
    Then 'Table Properties' dialog pops up

    When I switch to Table tab
    Then I check the String in the Name field
    And it should be the same as I input in step 3

    When I alter the name string and click OK button
    Then the changes should be reflected in the table properties

    When I repeat the previous checks
    Then all should be correct

    When I select the table and copy it
    And I create a new SD and SC
    Then I paste the table in them
    And it should paste successfully

    When I perform Undo
    Then it should undo successfully

    When I perform Redo
    Then it should redo successfully

    And I note the importance of these actions

