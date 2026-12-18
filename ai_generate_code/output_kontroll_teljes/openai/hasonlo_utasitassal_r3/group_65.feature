# Csoport: 65
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-620_AutoText_-_Add_path.html

Feature: Auto Text Functionality

  Background: 
    Given a new software is created
    And the Auto Text dialog is opened

  Scenario Outline: Add paths to Auto Text
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks the Add button and selects a path named <pathName>
    Then the <pathName> is added to the list
    When the user clicks Cancel
    Then the Select Paths dialog is closed
    When the user reopens the Select Paths dialog
    Then the <pathName> is <pathStatus>
    
    Examples:
      | pathName | pathStatus           |
      | path1    | exists in the list   |
      | path2    | not in the list      |
      | pathN    | exists in the list   |

  Scenario: Add the same path to Auto Text
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks the Add button and selects a path named path1
    Then the path1 is added to the list
    When the user clicks OK and then clicks the Path button
    Then the path1 exists in the list
    When the user clicks the Add button and adds the same path
    Then an information dialog pops up
    When the user clicks OK
    Then the path is not added to the list repeatedly
    When the user clicks OK and reopens the Select Paths dialog
    Then the path is not added to the list repeatedly

  Scenario: Add multiple different paths to Auto Text
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks the Add button and selects a path named path1
    Then the path1 is added to the list
    When the user reopens the Select Paths dialog
    Then the path1 exists in the list
    When the user clicks the Add button and adds another path named path2
    Then the path2 is added to the list
    When the user clicks Cancel
    Then the Select Paths dialog is closed
    When the user reopens the Select Paths dialog
    Then the path2 is not in the list
    When the user adds other paths
    Then all paths which are in Path dialog are in the list
