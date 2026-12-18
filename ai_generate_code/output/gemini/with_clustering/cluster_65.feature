# Cluster: 65
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Auto Text Path Management

Background:
Given a new document is created
And the Auto Text dialog is opened via Edit menu
And the Select Paths dialog is opened by clicking the Path button

Scenario: Add multiple paths at the same time
When I add "<path_name>" to the list
And I close the Select Paths dialog with "Cancel"
And I reopen the Select Paths dialog
Then the paths should not be present
When I reopen the Select Paths dialog
And I add "<path_name>" to the list
And I close the Select Paths dialog with "OK"
And I reopen the Select Paths dialog
Then the paths should be present in the list
And all paths should be visible in the Categories combo box

Examples:
| path_name |
| path1     |
| path2     |

Scenario: Add duplicate path
Given a path "path1" is already added to the list
When I attempt to add "path1" again
Then an information dialog pops up
And the path should not be added to the list repeatedly
And the path remains unique after reopening the dialog

Scenario Outline: Add and verify paths
When I add "<path_name>" to the list
Then the "<path_name>" is added to the list
And the "<path_name>" exists in the list upon reopening the dialog

Examples:
| path_name |
| path1     |
| path2     |