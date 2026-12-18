# Cluster: 65
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Auto Text Path Management

  Scenario Outline: Add several paths at the same time with cancel and confirm behavior
    Given a new SW document is created
    When the user selects menu Edit->Auto Text
    Then the Auto Text dialog pops up
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks Add, selects path <firstPath>, and confirms with OK
    Then <firstPath> is added to the list
    When the user repeats the add action several times with different paths
    Then the additional paths are added to the list
    When the user clicks Cancel
    Then the Select Paths dialog is closed
    When the user reopens the Select Paths dialog
    Then the added paths are not in the list
    When the user repeats the add action and clicks OK
    Then the Select Paths dialog is closed
    When the user reopens the Select Paths dialog
    Then the added paths are in the list
    When the user clicks Categories on the Auto Text dialog and selects the Path combo box
    Then all paths are in the list

    Examples:
      | firstPath |
      | path1     |

  Scenario Outline: Add the same path twice is prevented
    Given a new SW document is created
    When the user selects menu Edit->Auto Text
    Then the Auto Text dialog pops up
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks Add, selects path <pathName>, and confirms with OK
    Then <pathName> is added to the list
    When the user clicks OK and reopens the Path dialog
    Then <pathName> exists in the list
    When the user clicks Add and attempts to add the same <pathName> with OK
    Then an information dialog pops up
    When the user clicks OK on the information dialog
    Then the path is not added to the list repeatedly
    When the user clicks OK and reopens the Select Paths dialog
    Then the path is not added to the list repeatedly

    Examples:
      | pathName |
      | path1    |

  Scenario Outline: Add path and verify cancel discards unsaved addition
    Given a new Text Document is created
    When the user selects menu Edit->Auto Text
    Then the Auto Text dialog pops up
    When the user clicks the Path button
    Then the Select Paths dialog pops up
    When the user clicks Add, selects path <firstPath>, and confirms with OK
    Then <firstPath> is added to the list
    When the user reopens the Select Paths dialog
    Then <firstPath> exists in the list
    When the user clicks Add and adds another path <secondPath>
    Then <secondPath> is added to the list
    When the user clicks Cancel
    Then the Select Paths dialog is closed
    When the user reopens the Select Paths dialog
    Then <secondPath> is not in the list
    When the user repeats the add steps for additional paths
    Then the additional paths are added successfully
    When the user clicks Categories on the Auto Text dialog and selects the Path combo box
    Then all paths in the Path dialog are in the list

    Examples:
      | firstPath | secondPath |
      | path1     | path2      |