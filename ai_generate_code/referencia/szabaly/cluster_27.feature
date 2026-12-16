# Cluster: 27
# Referencia: szabalyalapu
# Tesztesetek száma: 4

Feature: Cluster 27

# Source: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
    Scenario: AOOTest-2184 Upgrade Install AOO on Linux
        Given Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
        When Click Next
        When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
        When Click Next
        When Complete Customer Information form and click Next
        When Select a setup type (Typical or Custom) and click Next
        When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
        When In Ready to Install the Program window: 1. If the current version is 3.x, do one of the following, and click Install - To remove 3.x and install 4.x, select Remove all older product versions. - To have both 3.x and 4.x on your computer, deselect Remove all older product versions. 2. If the current version is 4.x, but is older than the point version that you want to install, click Install
        When Click the Finish button
        When Launch AOO either from desktop shortcut or from startup group item
        Then AOO is launched (see expected result according to step 8)

# Source: AOOTest-2183_Clean_Install_AOO_on_Linux.html
    Scenario: AOOTest-2183 Clean Install AOO on Linux
        Given Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
        When Click Next
        When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
        When Click Next
        When Complete Customer Information form and click Next
        When Select a setup type (Typical or Custom) and click Next
        When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
        When In Ready to Install the Program window: 1. If the current version is 3.x, do one of the following, and click Install - To remove 3.x and install 4.x, select Remove all older product versions. - To have both 3.x and 4.x on your computer, deselect Remove all older product versions. 2. If the current version is 4.x, but is older than the point version that you want to install, click Install
        When Click the Finish button
        When Launch AOO either from desktop shortcut or from startup group item
        Then AOO is launched (see expected result according to step 8)

# Source: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
    Scenario: AOOTest-2182 Upgrade Install AOO on Windows
        Given Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
        When Click Next
        When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
        When Click Next
        When Complete Customer Information form and click Next
        When Select a setup type (Typical or Custom) and click Next
        When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
        When In Ready to Install the Program window: 1. If the current version is 3.x, do one of the following, and click Install - To remove 3.x and install 4.x, select Remove all older product versions. - To have both 3.x and 4.x on your computer, deselect Remove all older product versions. 2. If the current version is 4.x, but is older than the point version that you want to install, click Install
        When Click the Finish button
        When Launch AOO either from desktop shortcut or from startup group item
        Then AOO is launched (see expected result according to step 8)

# Source: AOOTest-2181_Clean_Install_AOO_on_Windows.html
    Scenario: AOOTest-2181 Clean Install AOO on Windows
        Given Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
        When Click Next
        When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
        When Click Next
        When Complete Customer Information form and click Next
        When Select a setup type (Typical or Custom) and click Next
        When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
        When Click the Finish button
        When Launch AOO either from desktop shortcut or from startup group item
        Then AOO is launched
