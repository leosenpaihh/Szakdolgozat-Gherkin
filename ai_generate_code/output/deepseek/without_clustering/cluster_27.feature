# Cluster: 27
# AI: DEEPSEEK
# Tesztesetek száma: 4

# Source: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
Feature: Upgrade Install AOO on Linux

Scenario: Complete upgrade installation of Apache OpenOffice on Linux
Given the user has downloaded the Apache OpenOffice file
When the user navigates to the Apache OpenOffice file using Windows Explorer or Mozilla/Netscape's Download Manager and launches the unpacking and installation program
Then the Installation Preparation window is displayed to note that the installation files need to be unpacked and copied to the hard disk
When the user clicks Next
Then the Select Folder window is displayed
When the user accepts the destination folder name displayed in the text box or enters the name of the folder in which to save the unpacked files, and clicks Unpack
Then the AOO 4.x Installation Wizard is displayed once the files are unpacked
When the user clicks Next
Then the Customer Information window appears
When the user completes the Customer Information form and clicks Next
Then the Setup Type window is displayed
When the user selects a setup type (Typical or Custom) and clicks Next
Then the Ready to Install the Program window is displayed
When the user clicks the Back button to return to previous windows to change installation options, or clicks Install to begin the installation process
Then once the installation process is done, the Installation Wizard Completed window is displayed
When the current version is 3.x and the user selects Remove all older product versions and clicks Install
Then AOO 3.x is removed and 4.x is installed with the startup group item, desktop icon, and Add/Remove Programs list entry all referring to 4.x
When the current version is 3.x and the user deselects Remove all older product versions and clicks Install
Then AOO 4.x is installed and each version has its own startup group item, desktop icon, and Add/Remove Programs list entry
When the current version is 4.x but older than the point version to install and the user clicks Install
Then the older version is removed and the later version is installed with the startup group item, desktop icon, and Add/Remove Programs list entry all referring to the later version
When the user clicks the Finish button
Then AOO is installed on the system
When the user launches AOO either from the desktop shortcut or from the startup group item
Then AOO is launched according to the expected result of the installation options

# Source: AOOTest-2183_Clean_Install_AOO_on_Linux.html
Feature: Clean Install AOO on Linux

Scenario: Install Apache OpenOffice on Linux using the unpacking and installation program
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
  When In Ready to Install the Program window: 1. If the current version is 3.x, do one of the following, and click Install - To remove 3.x and install 4.x, select Remove all older product versions. - To have both 3.x and 4.x on your computer, deselect Remove all older product versions. 2. If the current version is 4.x, but is older than the point version that you want to install, click Install
  Then 1.If the current version is 3.x, - AOO 3.x will be removed and 4.x will be installed, the startup group item, desktop icon, and entry in the Add/Remove Programs list will all refer to 4.x. - AOO 4.x is installed, each version will have its own startup group item, desktop icon, and entry in the Add/Remove Programs list. 2. If the current version is 4.x, but is older than the point version that you want to install (for example, you have 4.0.0 but want to install 4.0.1), the older version will be removed and the later one will be installed. The startup group item, desktop icon, and entry in the Add/Remove Programs list will all refer to the later version.
  When Click the Finish button
  Then AOO is installed on your system (see expected result in step 8)
  When Launch AOO either from desktop shortcut or from startup group item
  Then AOO is launched (see expected result according to step 8)

# Source: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
Feature: Upgrade Install AOO on Windows

Background:
  Given there are older product versions installed already

Scenario Outline: Upgrade installation of Apache OpenOffice on Windows
  When <action>
  Then <expected_result>

Examples:
  | action | expected_result |
  | Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program | The Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk |
  | Click Next | The Select Folder window is displayed |
  | Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack | Once the files are unpacked, the AOO 4.x Installation Wizard is displayed |
  | Click Next | The Customer Information window appears |
  | Complete Customer Information form and click Next | The Setup Type window is displayed |
  | Select a setup type (Typical or Custom) and click Next | The Ready to Install the Program window is displayed |
  | Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process | Once the installation process done, the Installation Wizard Completed window is displayed |
  | In Ready to Install the Program window: 1. If the current version is 3.x, do one of the following, and click Install - To remove 3.x and install 4.x, select Remove all older product versions. - To have both 3.x and 4.x on your computer, deselect Remove all older product versions. 2. If the current version is 4.x, but is older than the point version that you want to install, click Install | 1. If the current version is 3.x, - AOO 3.x will be removed and 4.x will be installed, the startup group item, desktop icon, and entry in the Add/Remove Programs list will all refer to 4.x. - AOO 4.x is installed, each version will have its own startup group item, desktop icon, and entry in the Add/Remove Programs list. 2. If the current version is 4.x, but is older than the point version that you want to install (for example, you have 4.0.0 but want to install 4.0.1), the older version will be removed and the later one will be installed. The startup group item, desktop icon, and entry in the Add/Remove Programs list will all refer to the later version. |
  | Click the Finish button | AOO is installed on your system (see expected result in step 8) |
  | Launch AOO either from desktop shortcut or from startup group item | AOO is launched (see expected result according to step 8) |

# Source: AOOTest-2181_Clean_Install_AOO_on_Windows.html
Feature: Clean Install AOO on Windows

Scenario Outline: Clean install Apache OpenOffice 4.x on Windows
  Given there are no older product versions installed, if there are, they are uninstalled
  When I navigate to the Apache OpenOffice file I downloaded and launch the unpacking and installation program
  Then the Installation Preparation window is displayed to note that I need to unpack the installation files and copy them to my hard disk
  When I click Next
  Then the Select Folder window is displayed
  When I accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
  Then once the files are unpacked, the AOO 4.x Installation Wizard is displayed
  When I click Next
  Then the Customer Information window appears
  When I complete the Customer Information form and click Next
  Then the Setup Type window is displayed
  When I select a setup type "<setup_type>" and click Next
  Then the Ready to Install the Program window is displayed
  When I click the Back button to return to previous windows to change my installation options, otherwise click Install to begin the installation process
  Then once the installation process is done, the Installation Wizard Completed window is displayed
  When I click the Finish button
  Then AOO is installed on my system
  When I launch AOO either from the desktop shortcut or from the startup group item
  Then AOO is launched

  Examples:
    | setup_type |
    | Typical    |
    | Custom     |

