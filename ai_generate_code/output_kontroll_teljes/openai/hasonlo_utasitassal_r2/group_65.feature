# Csoport: 65
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-620_AutoText_-_Add_path.html

Feature: Auto Text Path Management

  Background:
    Given a new text document is created
    And the Auto Text dialog is opened

  Scenario Outline: Add paths to the Auto Text
    When the Path button is clicked
    Then the Select Paths dialog pops up
    When the Add button is clicked and a path named <pathName> is selected
    Then <expectedResult>
    When <action>
    Then <expectedOutcome>

    Examples:
      | pathName | expectedResult                        | action                                | expectedOutcome                             |
      | path1    | the path1 is added to the list       | Click Cancel                          | The Select Paths dialog is closed           |
      | pathN    | the pathN are added to the list      | Reopen Select Paths dialog            | The pathN are not added in the list         |
      | path1    | the path1 exists in the list         | Click OK and click the Path button    | The path1 exists in the list                |
      | path1    | an information dialog pops up         | Click Add button, add the same path   | The path is not added to the list repeatedly |
      | path2    | the path2 is added to the list       | Reopen Select Paths dialog            | The path2 is not in the list                |
      | other    | Add successfully                      | Do steps 4 and 5 with other paths    | All paths which are in Path dialog are in the list |
