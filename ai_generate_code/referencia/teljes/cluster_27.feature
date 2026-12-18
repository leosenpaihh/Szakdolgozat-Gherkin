# Cluster: 27
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 4

Feature: Cluster 27

# Source: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
    Scenario: AOOTest-2184 Upgrade Install AOO on Linux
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

# Source: AOOTest-2183_Clean_Install_AOO_on_Linux.html
    Scenario: AOOTest-2183 Clean Install AOO on Linux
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
    Scenario: AOOTest-2182 Upgrade Install AOO on Windows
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

# Source: AOOTest-2181_Clean_Install_AOO_on_Windows.html
    Scenario: AOOTest-2181 Clean Install AOO on Windows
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
