# Csoport: 27
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Apache OpenOffice Installation

  Background:
    Given the Apache OpenOffice installation file has been downloaded

  Scenario Outline: Clean install of Apache OpenOffice on <platform>
    Given there are no older product versions installed
    When the user launches the unpacking and installation program
    Then the Installation Preparation window is displayed
    When the user clicks Next
    Then the Select Folder window is displayed
    When the user accepts the destination folder and clicks Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks Install
    Then the Installation Wizard Completed window is displayed
    When the user clicks Finish
    Then AOO is installed on the system
    When the user launches AOO from the desktop shortcut or startup group item
    Then AOO is launched

    Examples:
      | platform |
      | Windows  |
      | Linux    |

  Scenario Outline: Upgrade install of Apache OpenOffice on <platform> with <currentVersion>
    Given there are older product versions installed
    And the current version is <currentVersion>
    When the user launches the unpacking and installation program
    Then the Installation Preparation window is displayed
    When the user clicks Next
    Then the Select Folder window is displayed
    When the user accepts the destination folder and clicks Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user handles older product versions as <action> and clicks Install
    Then the Installation Wizard Completed window is displayed
    When the user clicks Finish
    Then AOO is installed on the system according to the selected action
    When the user launches AOO from the desktop shortcut or startup group item
    Then AOO is launched according to the selected action

    Examples:
      | platform | currentVersion | action                                      |
      | Windows  | 3.x            | Remove all older product versions           |
      | Windows  | 3.x            | Deselect Remove all older product versions  |
      | Windows  | 4.x            | Click Install                               |
      | Linux    | 3.x            | Remove all older product versions           |
      | Linux    | 3.x            | Deselect Remove all older product versions  |
      | Linux    | 4.x            | Click Install                               |
