# Csoport: 27
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Installation of Apache OpenOffice

  Background: 
    Given There are older product versions installed already

  Scenario: Upgrade Install Apache OpenOffice on Linux
    Given Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
    Then The Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk
    When Click Next
    Then The Select Folder window is displayed
    When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
    Then Once the files are unpacked, the AOO 4.x Installation Wizard is displayed
    When Click Next
    Then The Customer Information window appears
    When Complete Customer Information form and click Next
    Then The Setup Type window is displayed
    When Select a setup type (Typical or Custom) and click Next
    Then The Ready to Install the Program window is displayed
    When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
    Then Once the installation process done, the Installation Wizard Completed window is displayed
    When In Ready to Install the Program window: if the current version is 3.x, do one of the following, and click Install - To remove 3.x and install 4.x, select Remove all older product versions. - To have both 3.x and 4.x on your computer, deselect Remove all older product versions
    Then If the current version is 3.x, AOO 3.x will be removed and 4.x will be installed, the startup group item, desktop icon, and entry in the Add/Remove Programs list will all refer to 4.x
    When Click the Finish button
    Then AOO is installed on your system
    When Launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched

  Scenario: Clean Install Apache OpenOffice on Linux
    Given There are no older product versions, if it have, please uninstall them
    Given Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
    Then The Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk
    When Click Next
    Then The Select Folder window is displayed
    When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
    Then Once the files are unpacked, the AOO 4.x Installation Wizard is displayed
    When Click Next
    Then The Customer Information window appears
    When Complete Customer Information form and click Next
    Then The Setup Type window is displayed
    When Select a setup type (Typical or Custom) and click Next
    Then The Ready to Install the Program window is displayed
    When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
    Then Once the installation process done, the Installation Wizard Completed window is displayed
    When Click the Finish button
    Then AOO is installed on your system
    When Launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched

  Scenario: Upgrade Install Apache OpenOffice on Windows
    Given There are older product versions installed already
    Given Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
    Then The Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk
    When Click Next
    Then The Select Folder window is displayed
    When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
    Then Once the files are unpacked, the AOO 4.x Installation Wizard is displayed
    When Click Next
    Then The Customer Information window appears
    When Complete Customer Information form and click Next
    Then The Setup Type window is displayed
    When Select a setup type (Typical or Custom) and click Next
    Then The Ready to Install the Program window is displayed
    When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
    Then Once the installation process done, the Installation Wizard Completed window is displayed
    When In Ready to Install the Program window: if the current version is 3.x, do one of the following, and click Install - To remove 3.x and install 4.x, select Remove all older product versions. - To have both 3.x and 4.x on your computer, deselect Remove all older product versions
    Then If the current version is 3.x, AOO 3.x will be removed and 4.x will be installed, the startup group item, desktop icon, and entry in the Add/Remove Programs list will all refer to 4.x
    When Click the Finish button
    Then AOO is installed on your system
    When Launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched

  Scenario: Clean Install Apache OpenOffice on Windows
    Given There are no older product versions, if it have, please uninstall them
    Given Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
    Then The Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk
    When Click Next
    Then The Select Folder window is displayed
    When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
    Then Once the files are unpacked, the AOO 4.x Installation Wizard is displayed
    When Click Next
    Then The Customer Information window appears
    When Complete Customer Information form and click Next
    Then The Setup Type window is displayed
    When Select a setup type (Typical or Custom) and click Next
    Then The Ready to Install the Program window is displayed
    When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
    Then Once the installation process done, the Installation Wizard Completed window is displayed
    When Click the Finish button
    Then AOO is installed on your system
    When Launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched
