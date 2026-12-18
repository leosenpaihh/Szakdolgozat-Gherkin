# Cluster: 156
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 156
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-621_AutoText_-_Add_Remove_the_special_path.html
Feature: AutoText - Add Remove the special path

  Scenario: Verify the basic function of Auto Text adding and removing the special path
    Given a new Text Document is created
    When the user selects menu Edit - Auto Text
    Then the Auto Text dialog pops up
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks the Add button, selects the special path, and clicks OK
    Then the special path is added to the list
    When the user clicks OK
    Then the Select Paths dialog is closed
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user deletes the special path and clicks OK
    Then the Select Paths dialog is closed
    When the user reopens the Select Paths dialog
    Then the special path is deleted

