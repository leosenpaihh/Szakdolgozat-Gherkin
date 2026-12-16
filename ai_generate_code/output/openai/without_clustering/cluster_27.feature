# Cluster: 27
# AI: OPENAI
# Tesztesetek száma: 4

# Source: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
Feature: Installation of Apache OpenOffice on Linux

  Background:
    Given I have downloaded the Apache OpenOffice installation file

  Scenario: Upgrade and Install Apache OpenOffice
    When I navigate to the downloaded file using Windows Explorer or Mozilla/Netscape's Download Manager
    Then the Installation Preparation window is displayed
    And I click Next
    Then the Select Folder window is displayed
    And I accept the destination folder name or enter a new name and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    And I click Next
    Then the Customer Information window appears
    And I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    And I select a setup type (Typical or Custom) and click Next
    Then the Ready to Install the Program window is displayed
    And I click the Back button to return to previous windows or click Install to begin the installation process
    Then the Installation Wizard Completed window is displayed
    And in the Ready to Install the Program window, if the current version is 3.x, I choose to remove 3.x and install 4.x or keep both versions by deselecting the option to remove older versions
    And if the current version is 4.x but older than the version I want to install, I click Install
    Then AOO is installed on my system
    And I launch AOO either from the desktop shortcut or from the startup group item
    Then AOO is launched

# Source: AOOTest-2183_Clean_Install_AOO_on_Linux.html
Feature: Clean Install of Apache OpenOffice on Linux

  Background:
    Given I have downloaded the Apache OpenOffice installation file

  Scenario: Install Apache OpenOffice on Linux
    When I navigate to the file and launch the unpacking and installation program
    Then the Installation Preparation window is displayed
    When I click Next
    Then the Select Folder window is displayed
    When I accept the destination folder name or enter a new one and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type and click Next
    Then the Ready to Install the Program window is displayed
    When I click the Back button to change my installation options or click Install to begin the installation
    Then the Installation Wizard Completed window is displayed
    When I take action based on my current version and click Install
    Then AOO is installed on my system
    When I launch AOO from the desktop shortcut or startup group item
    Then AOO is launched

# Source: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
Feature: Upgrading OpenOffice for Windows

  Background: 
    Given the current version is 3.x
    And there are older product versions installed already

  Scenario: Upgrade OpenOffice from 3.x to 4.x
    When I navigate to the Apache OpenOffice file I downloaded
    And I launch the unpacking and installation program
    Then the Installation Preparation window is displayed
    When I click Next
    Then the Select Folder window is displayed
    When I accept the destination folder name displayed and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type and click Next
    Then the Ready to Install the Program window is displayed
    When I select Remove all older product versions and click Install
    Then AOO 3.x will be removed and AOO 4.x will be installed
    And the startup group item, desktop icon, and entry in the Add/Remove Programs list will all refer to 4.x
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO from desktop shortcut
    Then AOO is launched

  Scenario: Upgrade OpenOffice from 4.x to a newer point version
    Given the current version is 4.0.0 and I want to install 4.0.1
    When I navigate to the Apache OpenOffice file I downloaded
    And I launch the unpacking and installation program
    Then the Installation Preparation window is displayed
    When I click Next
    Then the Select Folder window is displayed
    When I accept the destination folder name displayed and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type and click Next
    Then the Ready to Install the Program window is displayed
    When I click Install
    Then AOO 4.x is installed, and the entry in the Add/Remove Programs list will refer to the later version
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO from desktop shortcut
    Then AOO is launched

# Source: AOOTest-2181_Clean_Install_AOO_on_Windows.html
Feature: Clean Install of Apache OpenOffice on Windows

  Background:
    Given there are no older product versions installed

  Scenario: Successfully install Apache OpenOffice 4.x
    When I navigate to the Apache OpenOffice file I downloaded using Windows Explorer or Mozilla/Netscape's Download Manager
    Then the Installation Preparation window is displayed
    When I click Next
    Then the Select Folder window is displayed
    When I accept the destination folder name or enter a new name and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type (Typical or Custom) and click Next
    Then the Ready to Install the Program window is displayed
    When I click Install to begin the installation process
    Then the Installation Wizard Completed window is displayed
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched

