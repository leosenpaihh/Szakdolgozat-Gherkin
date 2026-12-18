# Cluster: 65
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Auto Text Functionality

  Background: 
    Given a new software document is created
    
  Scenario Outline: Add paths to Auto Text
    When I select the menu "Edit - Auto Text"
    Then the Auto Text dialog pops up
    When I click the Path button
    Then the Select Paths dialog pops up
    When I click the Add button and select the path "<path_name>", then click OK
    Then the path "<path_name>" is added to the list
    Examples:
      | path_name |
      | path1     |
      | path2     |
    
  Scenario: Verify adding the same path
    When I click the Add button and select the path "path1", then click OK
    Then the path1 exists in the list
    When I click the Add button and add the same path "path1", then click OK
    Then an information dialog pops up 
    And I click OK button
    Then the path is not added to the list repeatedly

  Scenario: Verify path existence after closure
    When I click the Cancel button
    Then the Select Paths dialog is closed
    When I reopen the Select Paths dialog
    Then the path2 is not in the list
    When I add other paths
    Then they are added successfully
    When I click the Categories button on the Auto Text dialog and click the combo box Path
    Then all paths which are in the Path dialog are in the list