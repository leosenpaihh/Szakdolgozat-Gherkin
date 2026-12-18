# Cluster: 65
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
Feature: Auto Text Functionality

  Background:
    Given I have opened the application

  Scenario: Add several paths at the same time
    When I create a new Auto Text
    And I select the menu Edit and choose Auto Text
    Then the Auto Text dialog should pop up
    When I click the Path button
    Then the Select Paths dialog should pop up
    When I click the Add button and select a path named path1 and click OK
    Then path1 should be added to the list
    When I repeat the previous step several times selecting different paths to add
    Then pathN should be added to the list
    When I click Cancel
    Then the Select Paths dialog should be closed
    When I reopen the Select Paths dialog
    Then pathN should not be added to the list
    When I repeat the step of adding paths and click the OK button
    Then the Select Paths dialog should be closed
    When I reopen the Select Paths dialog
    Then pathN should be added to the list
    When I click the Categories button on the Auto Text dialog and select the combo box Path
    Then all paths should be in the list

# Source: AOOTest-794_AutoText_-_Add_the_same_path.html
Feature: Auto Text Functionality

  Background:
    Given I have opened the software

  Scenario: Verify the basic function of Auto Text
    When I select menu Edit and choose Auto Text
    Then the Auto Text dialog pops up
    When I click the Path button
    Then the Select Paths dialog pops up
    When I click the Add button and select a path named path1 and press OK
    Then path1 is added to the list
    When I click OK and then click the Path button
    Then path1 exists in the list
    When I click the Add button and add the same path and press OK
    Then an information dialog pops up
    When I click the OK button
    Then the path is not added to the list repeatedly
    When I click OK and reopen the Select Paths dialog
    Then the path is not added to the list repeatedly

# Source: AOOTest-620_AutoText_-_Add_path.html
Feature: Auto Text Path Management

  Background:
    Given a user has opened a new text document

  Scenario: Add paths to Auto Text
    When the user selects the menu Edit -> Auto Text
    Then the Auto Text dialog pops up
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks the Add button, selects a path named path1, and clicks OK
    Then path1 is added to the list
    When the user reopens the Select Paths dialog
    Then path1 exists in the list
    When the user clicks the Add button and adds another path named path2
    Then path2 is added to the list
    When the user clicks the Cancel button
    Then the Select Paths dialog is closed
    When the user reopens the Select Paths dialog
    Then path2 is not in the list
    When the user repeats the process to add other paths
    Then all paths are added successfully
    When the user clicks the Categories button on the Auto Text dialog and selects the combo box Path
    Then all paths which are in the Path dialog are displayed in the list
    And the importance is noted as manual

