# Csoport: 65
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-620_AutoText_-_Add_path.html

Feature: Auto Text Path Management

  Scenario: Add several paths at the same time
    Given a new spreadsheet document is created
    When the user selects Edit - Auto Text from the menu
    Then the Auto Text dialog pops up
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks Add, selects a path named path1, and clicks OK
    Then path1 is added to the list
    When the user repeats adding different paths several times
    Then pathN are added to the list
    When the user clicks Cancel
    Then the Select Paths dialog is closed
    When the user reopens the Select Paths dialog
    Then pathN are not in the list
    When the user adds paths again and clicks OK
    Then the Select Paths dialog is closed
    When the user reopens the Select Paths dialog
    Then pathN are added in the list
    When the user clicks Categories on the Auto Text dialog and selects the Path combo box
    Then all paths are in the list

  Scenario: Add the same path
    Given a new spreadsheet document is created
    When the user selects Edit - Auto Text from the menu
    Then the Auto Text dialog pops up
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks Add, selects a path named path1, and clicks OK
    Then path1 is added to the list
    When the user clicks OK and clicks the Path button again
    Then path1 exists in the list
    When the user clicks Add and adds the same path and clicks OK
    Then an information dialog pops up
    When the user clicks OK
    Then the path is not added to the list repeatedly
    When the user clicks OK and reopens the Select Paths dialog
    Then the path is not added to the list repeatedly

  Scenario: Add path
    Given a new text document is created
    When the user selects Edit - Auto Text from the menu
    Then the Auto Text dialog pops up
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks Add, selects a path named path1, and clicks OK
    Then path1 is added to the list
    When the user reopens the Select Paths dialog
    Then path1 exists in the list
    When the user clicks Add and adds another path named path2
    Then path2 is added to the list
    When the user clicks Cancel
    Then the Select Paths dialog is closed
    When the user reopens the Select Paths dialog
    Then path2 is not in the list
    When the user adds other paths
    Then they are added successfully
    When the user clicks Categories on the Auto Text dialog and selects the Path combo box
    Then all paths in the Path dialog are in the list
