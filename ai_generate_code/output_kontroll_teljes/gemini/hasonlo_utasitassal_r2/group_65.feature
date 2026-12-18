# Csoport: 65
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-620_AutoText_-_Add_path.html

Feature: Auto Text Path Management

Background:
Given a new document is opened
And the Auto Text dialog is opened via Edit menu

Scenario: Add multiple paths to Auto Text
When I click the Path button
And I add multiple paths one by one
And I click Cancel
Then the added paths are not persisted in the Select Paths dialog
When I reopen the Select Paths dialog
And I add paths and click OK
Then the paths are persisted in the Select Paths dialog
And the paths appear in the Auto Text categories list

Scenario: Prevent adding the same path multiple times
When I click the Path button
And I add "path1" to the list
And I click OK
And I reopen the Select Paths dialog
And I attempt to add "path1" again
Then an information dialog pops up
And the path is not added to the list repeatedly

Scenario Outline: Add and manage individual paths
When I click the Path button
And I add "<path_name>" to the list
And I reopen the Select Paths dialog
Then the "<path_name>" exists in the list
When I click Cancel
Then the Select Paths dialog is closed
When I reopen the Select Paths dialog
Then the "<path_name>" is not in the list

Examples:
| path_name |
| path1     |
| path2     |
