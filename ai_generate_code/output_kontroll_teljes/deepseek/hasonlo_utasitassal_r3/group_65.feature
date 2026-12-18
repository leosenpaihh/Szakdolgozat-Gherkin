# Csoport: 65
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-620_AutoText_-_Add_path.html

Feature: Auto Text Path Management

  Background:
    Given a new document is created
    And the Auto Text dialog is opened via the Edit menu

  Scenario: Add several paths at the same time
    When the Path button is clicked
    Then the Select Paths dialog pops up
    When the Add button is clicked, a path named path1 is selected, and OK is clicked
    Then path1 is added to the list
    When the Add button is clicked several times to add different paths
    Then pathN are added to the list
    When Cancel is clicked
    Then the Select Paths dialog is closed
    When the Select Paths dialog is reopened
    Then pathN are not added in the list
    When the Add button is clicked several times and OK is clicked
    Then the Select Paths dialog is closed
    When the Select Paths dialog is reopened
    Then pathN are added in the list
    When the Categories button is clicked and the Path combo box is selected
    Then all paths are in the list

  Scenario: Add the same path
    When the Path button is clicked
    Then the Select Paths dialog pops up
    When the Add button is clicked, a path named path1 is selected, and OK is clicked
    Then path1 is added to the list
    When OK is clicked and the Path button is clicked again
    Then path1 exists in the list
    When the Add button is clicked, the same path is added, and OK is clicked
    Then an information dialog pops up
    When OK is clicked
    Then the path is not added to the list repeatedly
    When OK is clicked and the Select Paths dialog is reopened
    Then the path is not added to the list repeatedly

  Scenario: Add path
    When the Path button is clicked
    Then the Select Paths dialog pops up
    When the Add button is clicked, a path is selected, named path1, and OK is clicked
    Then path1 is added to the list
    When the Select Paths dialog is reopened
    Then path1 exists in the list
    When the Add button is clicked and another path named path2 is added
    Then path2 is added to the list
    When the Cancel button is clicked
    Then the Select Paths dialog is closed
    When the Select Paths dialog is reopened
    Then path2 is not in the list
    When the Add button is clicked, path selection is confirmed, and other paths are added
    Then the paths are added successfully
    When the Categories button is clicked and the Path combo box is selected
    Then all paths which are in the Path dialog are in the list
