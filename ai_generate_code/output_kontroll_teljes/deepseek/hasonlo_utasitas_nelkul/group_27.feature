# Csoport: 27
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Apache OpenOffice Installation

  Scenario: AOOTest-2184 Upgrade Install AOO on Linux
    Given the user has downloaded the Apache OpenOffice 4.x file
    When the user navigates to the Apache OpenOffice file using Windows Explorer or Mozilla/Netscape's Download Manager and launches the unpacking and installation program
    Then the Installation Preparation window is displayed to note that the user needs to unpack the installation files and copy them to the hard disk
    When the user clicks Next
    Then the Select Folder window is displayed
    When the user accepts the destination folder name displayed in the text box or enters the name of the folder in which to save the unpacked files and clicks Unpack
    Then once the files are unpacked the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type (Typical or Custom) and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks the Back button to return to previous windows to change installation options or clicks Install to begin the installation process
    Then once the installation process is done the Installation Wizard Completed window is displayed
    When the user in the Ready to Install the Program window if the current version is 3.x selects Remove all older product versions to remove 3.x and install 4.x or deselects Remove all older product versions to have both 3.x and 4.x on the computer and clicks Install, or if the current version is 4.x but is older than the point version that the user wants to install clicks Install
    Then if the current version is 3.x and Remove all older product versions is selected AOO 3.x will be removed and 4.x will be installed and the startup group item desktop icon and entry in the Add/Remove Programs list will all refer to 4.x
    And if the current version is 3.x and Remove all older product versions is deselected AOO 4.x is installed and each version will have its own startup group item desktop icon and entry in the Add/Remove Programs list
    And if the current version is 4.x but is older than the point version that the user wants to install the older version will be removed and the later one will be installed and the startup group item desktop icon and entry in the Add/Remove Programs list will all refer to the later version
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO either from desktop shortcut or from startup group item
    Then AOO is launched

  Scenario: AOOTest-2183 Clean Install AOO on Linux
    Given the user has downloaded the Apache OpenOffice 4.x file
    When the user navigates to the Apache OpenOffice file using Windows Explorer or Mozilla/Netscape's Download Manager and launches the unpacking and installation program
    Then the Installation Preparation window is displayed to note that the user needs to unpack the installation files and copy them to the hard disk
    When the user clicks Next
    Then the Select Folder window is displayed
    When the user accepts the destination folder name displayed in the text box or enters the name of the folder in which to save the unpacked files and clicks Unpack
    Then once the files are unpacked the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type (Typical or Custom) and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks the Back button to return to previous windows to change installation options or clicks Install to begin the installation process
    Then once the installation process is done the Installation Wizard Completed window is displayed
    When the user in the Ready to Install the Program window if the current version is 3.x selects Remove all older product versions to remove 3.x and install 4.x or deselects Remove all older product versions to have both 3.x and 4.x on the computer and clicks Install, or if the current version is 4.x but is older than the point version that the user wants to install clicks Install
    Then if the current version is 3.x and Remove all older product versions is selected AOO 3.x will be removed and 4.x will be installed and the startup group item desktop icon and entry in the Add/Remove Programs list will all refer to 4.x
    And if the current version is 3.x and Remove all older product versions is deselected AOO 4.x is installed and each version will have its own startup group item desktop icon and entry in the Add/Remove Programs list
    And if the current version is 4.x but is older than the point version that the user wants to install the older version will be removed and the later one will be installed and the startup group item desktop icon and entry in the Add/Remove Programs list will all refer to the later version
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO either from desktop shortcut or from startup group item
    Then AOO is launched

  Scenario: AOOTest-2182 Upgrade Install AOO on Windows
    Given there are older product versions installed already
    And the user has downloaded the Apache OpenOffice 4.x file
    When the user navigates to the Apache OpenOffice file using Windows Explorer or Mozilla/Netscape's Download Manager and launches the unpacking and installation program
    Then the Installation Preparation window is displayed to note that the user needs to unpack the installation files and copy them to the hard disk
    When the user clicks Next
    Then the Select Folder window is displayed
    When the user accepts the destination folder name displayed in the text box or enters the name of the folder in which to save the unpacked files and clicks Unpack
    Then once the files are unpacked the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type (Typical or Custom) and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks the Back button to return to previous windows to change installation options or clicks Install to begin the installation process
    Then once the installation process is done the Installation Wizard Completed window is displayed
    When the user in the Ready to Install the Program window if the current version is 3.x selects Remove all older product versions to remove 3.x and install 4.x or deselects Remove all older product versions to have both 3.x and 4.x on the computer and clicks Install, or if the current version is 4.x but is older than the point version that the user wants to install clicks Install
    Then if the current version is 3.x and Remove all older product versions is selected AOO 3.x will be removed and 4.x will be installed and the startup group item desktop icon and entry in the Add/Remove Programs list will all refer to 4.x
    And if the current version is 3.x and Remove all older product versions is deselected AOO 4.x is installed and each version will have its own startup group item desktop icon and entry in the Add/Remove Programs list
    And if the current version is 4.x but is older than the point version that the user wants to install the older version will be removed and the later one will be installed and the startup group item desktop icon and entry in the Add/Remove Programs list will all refer to the later version
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO either from desktop shortcut or from startup group item
    Then AOO is launched

  Scenario: AOOTest-2181 Clean Install AOO on Windows
    Given there are no older product versions or if there are older product versions they have been uninstalled
    And the user has downloaded the Apache OpenOffice 4.x file
    When the user navigates to the Apache OpenOffice file using Windows Explorer or Mozilla/Netscape's Download Manager and launches the unpacking and installation program
    Then the Installation Preparation window is displayed to note that the user needs to unpack the installation files and copy them to the hard disk
    When the user clicks Next
    Then the Select Folder window is displayed
    When the user accepts the destination folder name displayed in the text box or enters the name of the folder in which to save the unpacked files and clicks Unpack
    Then once the files are unpacked the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type (Typical or Custom) and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks the Back button to return to previous windows to change installation options or clicks Install to begin the installation process
    Then once the installation process is done the Installation Wizard Completed window is displayed
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO either from desktop shortcut or from startup group item
    Then AOO is launched
