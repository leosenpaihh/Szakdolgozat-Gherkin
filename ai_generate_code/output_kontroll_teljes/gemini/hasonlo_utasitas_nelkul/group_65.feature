# Csoport: 65
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-620_AutoText_-_Add_path.html

Feature: Auto Text Path Management

Background:
  Given a new Text Document is open
  When I select menu Edit > Auto Text
  Then the Auto Text dialog pops up
  And I click the Path button
  Then the Select Paths dialog pops up

Scenario: Add several paths at the same time
  When I click the Add button and select path "path1"
  And I click OK
  Then "path1" is added to the list
  When I add several different paths to the list
  And I click Cancel
  Then the Select Paths dialog is closed
  When I reopen the Select Paths dialog
  Then the paths are not added to the list
  When I reopen the Select Paths dialog and click OK
  Then the Select Paths dialog is closed
  And the paths are added to the list
  When I click Categories and the Path combo box
  Then all added paths are in the list

Scenario: Add the same path
  When I click the Add button and select path "path1"
  And I click OK
  Then "path1" is added to the list
  When I click OK and then the Path button
  Then "path1" exists in the list
  When I click the Add button and select the same path "path1"
  And I click OK
  Then an information dialog pops up
  When I click OK button
  Then the path is not added to the list repeatedly
  And the path is not added to the list upon reopening the Select Paths dialog

Scenario: Add path
  When I click the Add button and select path "path1"
  And I click OK
  Then "path1" is added to the list
  When I reopen the Select Paths dialog
  Then "path1" exists in the list
  When I click the Add button and add another path "path2"
  And I click the Cancel button
  Then the Select Paths dialog is closed
  When I reopen the Select Paths dialog
  Then "path2" is not in the list
  When I add other paths and click OK
  Then paths are added successfully
  When I click Categories and the Path combo box
  Then all paths are in the list
