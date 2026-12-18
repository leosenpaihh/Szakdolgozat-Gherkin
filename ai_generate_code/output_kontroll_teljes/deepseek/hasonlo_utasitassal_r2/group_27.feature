# Csoport: 27
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Apache OpenOffice Installation

  Scenario: Clean install AOO on Linux
    Given no older product versions are installed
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

  Scenario: Upgrade install AOO on Linux with older version 3.x removed
    Given AOO 3.x is installed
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
    When the user selects Remove all older product versions and clicks Install
    Then AOO 3.x is removed and 4.x is installed
    And the startup group item, desktop icon, and Add/Remove Programs entry all refer to 4.x
    When the user clicks Finish
    Then AOO is installed on the system
    When the user launches AOO from the desktop shortcut or startup group item
    Then AOO is launched

  Scenario: Upgrade install AOO on Linux keeping older version 3.x
    Given AOO 3.x is installed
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
    When the user deselects Remove all older product versions and clicks Install
    Then AOO 4.x is installed alongside 3.x
    And each version has its own startup group item, desktop icon, and Add/Remove Programs entry
    When the user clicks Finish
    Then AOO is installed on the system
    When the user launches AOO from the desktop shortcut or startup group item
    Then AOO is launched

  Scenario: Upgrade install AOO on Linux with older point version 4.x
    Given AOO 4.x older than the target point version is installed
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
    Then the older version is removed and the later version is installed
    And the startup group item, desktop icon, and Add/Remove Programs entry all refer to the later version
    When the user clicks Finish
    Then AOO is installed on the system
    When the user launches AOO from the desktop shortcut or startup group item
    Then AOO is launched

  Scenario: Upgrade install AOO on Windows with older version 3.x removed
    Given older product versions are installed on Windows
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
    When the user selects Remove all older product versions and clicks Install
    Then AOO 3.x is removed and 4.x is installed
    And the startup group item, desktop icon, and Add/Remove Programs entry all refer to 4.x
    When the user clicks Finish
    Then AOO is installed on the system
    When the user launches AOO from the desktop shortcut or startup group item
    Then AOO is launched

  Scenario: Upgrade install AOO on Windows keeping older version 3.x
    Given older product versions are installed on Windows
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
    When the user deselects Remove all older product versions and clicks Install
    Then AOO 4.x is installed alongside 3.x
    And each version has its own startup group item, desktop icon, and Add/Remove Programs entry
    When the user clicks Finish
    Then AOO is installed on the system
    When the user launches AOO from the desktop shortcut or startup group item
    Then AOO is launched

  Scenario: Upgrade install AOO on Windows with older point version 4.x
    Given older product versions are installed on Windows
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
    Then the older version is removed and the later version is installed
    And the startup group item, desktop icon, and Add/Remove Programs entry all refer to the later version
    When the user clicks Finish
    Then AOO is installed on the system
    When the user launches AOO from the desktop shortcut or startup group item
    Then AOO is launched
