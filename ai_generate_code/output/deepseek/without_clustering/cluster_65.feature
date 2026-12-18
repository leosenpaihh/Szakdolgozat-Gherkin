# Cluster: 65
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
Feature: Auto Text - Add several paths at the same time
  Scenario: Verify the basic function of Auto Text
    Given New a SW
    When Select menu Edit->Auto Text
    Then The Auto Text dialog pops up
    When Click Path button
    Then The Select Paths dialog pops up
    When Click Add button, select a path, named path1, OK
    Then The path1 is added to the list
    When Do step 4 several times, select different paths to add
    Then The pathN are added to the list
    When Click Cancel
    Then The Select Paths dialog is closed
    When Reopen Select Paths dialog
    Then The pathN are not added in the list
    When Do step 5 again, Click OK button
    Then The Select Paths dialog is closed
    When Reopen Select Paths dialog
    Then The pathN are added in the list
    When Click Categories button on Auto Text dialog, click the combo box Path
    Then All paths are in the list

# Source: AOOTest-794_AutoText_-_Add_the_same_path.html
Feature: Auto Text - Add the same path

Scenario: Verify the basic function of Auto Text
Given a new SW is created
When Select menu Edit->Auto Text
Then The Auto Text dialog pops up
When Click Path button
Then The Select Paths dialog pops up
When Click Add button, select a path, named path1, OK
Then The path1 is added to the list
When Click OK, and click the Path button
Then The path1 exists in the list
When Click Add button, add the same path, OK
Then An information dialog pops up
When Click OK button
Then The path is not added to the list repeatedly
When Click OK and reopen Select Paths dialog
Then The path is not added to the list repeatedly

# Source: AOOTest-620_AutoText_-_Add_path.html
Feature: AutoText - Add path

  Scenario: Add and verify paths in AutoText dialog
    Given a new Text Document is created
    When the user selects menu Edit-)Auto Text
    Then the Auto Text dialog pops up
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks the Add button, selects a path named path1, and clicks OK
    Then the path1 is added to the list
    When the user reopens the Select Paths dialog
    Then the path1 exists in the list
    When the user clicks the Add button and adds another path named path2
    Then the path2 is added to the list
    When the user clicks the Cancel button
    Then the Select Paths dialog is closed
    When the user reopens the Select Paths dialog
    Then the path2 is not in the list
    When the user repeats adding other paths
    Then the paths are added successfully
    When the user clicks the Categories button on the Auto Text dialog and clicks the combo box Path
    Then all paths which are in the Path dialog are in the list

