# Cluster: 65
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
Feature: Auto Text - Add several paths at the same time

  Scenario: Verify the basic function of Auto Text
    Given a new SW is opened
    When I select menu Edit, Auto Text
    Then the Auto Text dialog pops up
    When I click Path button
    Then the Select Paths dialog pops up
    When I click Add button, select a path, named path1, and click OK
    Then the path1 is added to the list
    When I select different paths to add several times
    Then the pathN are added to the list
    When I click Cancel
    Then the Select Paths dialog is closed
    When I reopen the Select Paths dialog
    Then the pathN are not added in the list
    When I select different paths to add several times and click OK
    Then the Select Paths dialog is closed
    And I reopen the Select Paths dialog
    Then the pathN are added to the list
    When I click Categories button on Auto Text dialog and click the combo box Path
    Then all paths are in the list

# Source: AOOTest-794_AutoText_-_Add_the_same_path.html
Feature: Auto Text

Scenario: Verify the basic function of Auto Text when adding the same path
Given I have a new SW
When I select menu Edit then Auto Text
Then the Auto Text dialog pops up
When I click the Path button
Then the Select Paths dialog pops up
When I click the Add button, select a path named path1, and click OK
Then the path1 is added to the list
When I click OK and click the Path button
Then the path1 exists in the list
When I click the Add button, add the same path, and click OK
Then an information dialog pops up
When I click the OK button
Then the path is not added to the list repeatedly
When I click OK and reopen the Select Paths dialog
Then the path is not added to the list repeatedly

# Source: AOOTest-620_AutoText_-_Add_path.html
Feature: Auto Text Path Management

Scenario: Add and manage paths in Auto Text
Given a new text document is opened
When the user selects Edit then Auto Text from the menu
Then the Auto Text dialog appears
When the user clicks the Path button
Then the Select Paths dialog appears
When the user clicks Add and selects a path named path1
And clicks OK
Then path1 is added to the list
When the user reopens the Select Paths dialog
Then path1 exists in the list
When the user clicks Add and selects a path named path2
And clicks Cancel
Then the Select Paths dialog is closed
When the user reopens the Select Paths dialog
Then path2 is not in the list
When the user adds additional paths successfully
And the user clicks the Categories button on the Auto Text dialog
And clicks the Path combo box
Then all added paths appear in the list

