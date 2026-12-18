# Cluster: 156
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 156
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-621_AutoText_-_Add_Remove_the_special_path.html
Feature: Verify Auto Text special path functionality

Scenario: Add and remove the special path in Auto Text
Given a new text document is created
When I select Edit then Auto Text
Then the Auto Text dialog pops up
When I click the Path button
Then the Select Paths dialog pops up
When I click the Add button
And I select the special path %InstallPath%\Basis\share\autotext\en-US
And I click OK
Then the special path is added to the list
And I click OK
Then the Select Paths dialog is closed
When I click the Path button
Then the Select Paths dialog pops up
When I delete the special path
And I click OK
Then the Select Paths dialog is closed
When I reopen the Select Paths dialog
Then the special path is deleted

