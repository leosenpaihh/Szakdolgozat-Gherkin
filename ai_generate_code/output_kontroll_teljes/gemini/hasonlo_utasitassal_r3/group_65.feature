# Csoport: 65
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-620_AutoText_-_Add_path.html

Feature: Auto Text Path Management

Background:
Given a new document is created
And the Auto Text dialog is opened via menu Edit -> Auto Text
And the Select Paths dialog is opened by clicking the Path button

Scenario Outline: Add various paths to Auto Text
When I add "<path_name>" to the list
And I click "<action>" on the Select Paths dialog
Then the path status should be "<status>"
And if I reopen the Select Paths dialog, the path should be "<persistence>"

Examples:
| path_name | action | status | persistence |
| path1 | OK | added | saved |
| path2 | Cancel | added | not saved |

Scenario: Add multiple paths simultaneously
Given I add "path1" to the list
And I add additional paths to the list
When I click OK on the Select Paths dialog
Then all paths should be added to the list
And the Categories Path combo box should contain all added paths

Scenario: Prevent duplicate paths
Given "path1" has been added to the list
When I attempt to add the same "path1" again
Then an information dialog should pop up
And the path should not be added to the list repeatedly
