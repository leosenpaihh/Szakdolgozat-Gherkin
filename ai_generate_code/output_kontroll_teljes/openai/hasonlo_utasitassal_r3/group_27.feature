# Csoport: 27
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Apache OpenOffice Installation

  Background:
    Given the user has downloaded the Apache OpenOffice file
  
  Scenario Outline: Install Apache OpenOffice on Linux
    When the user navigates to the downloaded file
    And launches the unpacking and installation program
    Then the Installation Preparation window is displayed
    When the user clicks Next
    Then the Select Folder window is displayed
    When the user accepts or enters the destination folder name and clicks Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks the Back button or clicks Install
    Then the Installation Wizard Completed window is displayed
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO either from desktop shortcut or startup group item
    Then AOO is launched

  Examples:
    | Scenario                       |
    | AOOTest-2184_Upgrade_Install_AOO_on_Linux |
    | AOOTest-2183_Clean_Install_AOO_on_Linux   |

  Scenario Outline: Upgrade and Clean Install Apache OpenOffice on Windows
    Given there are older product versions installed
    When the user navigates to the downloaded file
    And launches the unpacking and installation program
    Then the Installation Preparation window is displayed
    When the user clicks Next
    Then the Select Folder window is displayed
    When the user accepts or enters the destination folder name and clicks Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks the Back button or clicks Install
    Then the Installation Wizard Completed window is displayed
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO either from desktop shortcut or startup group item
    Then AOO is launched

  Examples:
    | Scenario                       |
    | AOOTest-2182_Upgrade_Install_AOO_on_Windows |
    | AOOTest-2181_Clean_Install_AOO_on_Windows   |
