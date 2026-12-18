# Csoport: 27
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Install Apache OpenOffice on Linux and Windows

  Background:
    Given the Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk
    And I have downloaded the Apache OpenOffice file

  Scenario Outline: Install AOO on Linux
    When I navigate to the downloaded file
    And I launch the unpacking and installation program
    Then the Select Folder window is displayed
    When I accept the destination folder name or enter a new one and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type and click Next
    Then the Ready to Install the Program window is displayed
    When I click Install
    Then the Installation Wizard Completed window is displayed
    And AOO is installed on my system
    When I launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched

  Examples:
    | Scenario                             |
    | Upgrade Install AOO on Linux        |
    | Clean Install AOO on Linux          |

  Scenario Outline: Install AOO on Windows
    Given there are <version> older product versions installed already
    When I navigate to the downloaded file
    And I launch the unpacking and installation program
    Then the Select Folder window is displayed
    When I accept the destination folder name or enter a new one and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type and click Next
    Then the Ready to Install the Program window is displayed
    When I click Install
    Then the Installation Wizard Completed window is displayed
    And AOO is installed on my system
    When I launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched

  Examples:
    | version |
    | 3.x     |
    | none    |
