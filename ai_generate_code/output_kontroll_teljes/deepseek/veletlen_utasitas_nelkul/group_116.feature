# Csoport: 116
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html

Feature: TOC Settings Built-in Format Distinctive
  Scenario: Verify Distinctive TOC style appearance and jump functionality
    Given the sample file is open in AOO
    When I check the TOC in the first page
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well, so Ctrl+Click on TOC entry can jump to corresponding main content

  Scenario: Update TOC
    Given the sample file is open in AOO
    When I update TOC
    Then the TOC after update is same as before update

Feature: Upgrade Install AOO on Windows
  Background:
    Given there are older product versions installed already

  Scenario: Install AOO 4.x with option to remove or keep older versions
    When I navigate to the Apache OpenOffice file I downloaded using Windows Explorer or Mozilla/Netscape's Download Manager, then launch the unpacking and installation program
    Then the Installation Preparation window is displayed to note that I need to unpack the installation files and copy them to my hard disk
    When I click Next
    Then the Select Folder window is displayed
    When I accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
    Then once the files are unpacked, the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type (Typical or Custom) and click Next
    Then the Ready to Install the Program window is displayed
    When I click the Back button to return to previous windows to change my installation options, or otherwise click Install to begin the installation process
    Then once the installation process is done, the Installation Wizard Completed window is displayed
    When in the Ready to Install the Program window, if the current version is 3.x, I do one of the following and click Install: to remove 3.x and install 4.x, select Remove all older product versions; to have both 3.x and 4.x on my computer, deselect Remove all older product versions; if the current version is 4.x but is older than the point version that I want to install, I click Install
    Then if the current version is 3.x, AOO 3.x will be removed and 4.x will be installed, and the startup group item, desktop icon, and entry in the Add/Remove Programs list will all refer to 4.x
    And if I deselect Remove all older product versions, AOO 4.x is installed, and each version will have its own startup group item, desktop icon, and entry in the Add/Remove Programs list
    And if the current version is 4.x but is older than the point version that I want to install, the older version will be removed and the later one will be installed, and the startup group item, desktop icon, and entry in the Add/Remove Programs list will all refer to the later version
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO either from the desktop shortcut or from the startup group item
    Then AOO is launched
