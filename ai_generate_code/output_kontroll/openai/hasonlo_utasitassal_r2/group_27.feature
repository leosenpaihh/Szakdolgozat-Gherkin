# Csoport: 27
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Install Apache OpenOffice

  Background:
    Given the user navigates to the Apache OpenOffice file downloaded
    And launches the unpacking and installation program

  Scenario Outline: Install Apache OpenOffice on <OperatingSystem>
    When the Installation Preparation window is displayed
    Then the user should unpack the installation files and copy them to the hard disk
    When the user clicks Next
    Then the Select Folder window is displayed
    When the user accepts the destination folder name or enters a new folder name and clicks Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks the Back button to change installation options or clicks Install
    Then the Installation Wizard Completed window is displayed
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO either from desktop shortcut or from startup group item
    Then AOO is launched

  Examples:
    | OperatingSystem       |
    | Linux                 |
    | Windows               |

  Scenario: Upgrade Install Apache OpenOffice on Windows
    Given the user has older product versions installed
    When the user selects to remove older versions and installs the new version
    Then the installation updates the startup group item, desktop icon, and entry in the Add/Remove Programs list to refer to the latest version

  Scenario: Clean Install Apache OpenOffice on Windows
    Given there are no older product versions installed
    When the user unpacks and installs the downloaded Apache OpenOffice 4.x files
    Then the installation is successful and AOO is launched
