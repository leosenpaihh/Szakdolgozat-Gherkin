# Csoport: 27
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Apache OpenOffice Installation

  Scenario Outline: Install Apache OpenOffice
    Given the user has downloaded the Apache OpenOffice installation file
    And there is a system state of "<InstallationType>"
    When the user navigates to the file and launches the installation program
    Then the Installation Preparation window is displayed
    When the user clicks Next
    Then the Select Folder window is displayed
    When the user accepts or enters the folder name and clicks Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user proceeds to install the program
    And the installation process finishes
    Then the Installation Wizard Completed window is displayed
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO from the desktop shortcut or startup group
    Then AOO is launched successfully

    Examples:
      | InstallationType |
      | Clean Install |
      | Upgrade Install |

  Scenario: Clean Install AOO on Windows
    Given there are no older product versions installed
    When the user navigates to the file and launches the installation program
    Then the Installation Preparation window is displayed
    When the user clicks Next
    Then the Select Folder window is displayed
    When the user accepts or enters the folder name and clicks Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks Install
    Then the Installation Wizard Completed window is displayed
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO
    Then AOO is launched

  Scenario Outline: Upgrade Install AOO on Windows with existing versions
    Given there are older product versions installed
    When the user follows the installation steps to the Ready to Install the Program window
    And the user selects the version upgrade option "<UpgradeOption>"
    And the user clicks Install
    Then the older version is handled according to the selected "<UpgradeOption>"
    And the startup group, desktop icon, and program list entries are updated
    When the user completes the installation
    Then AOO is installed and launched

    Examples:
      | UpgradeOption |
      | Remove 3.x and install 4.x |
      | Keep 3.x and install 4.x |
      | Upgrade older 4.x to newer point version |
