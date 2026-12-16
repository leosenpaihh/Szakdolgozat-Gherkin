# Cluster: 27
# AI: GEMINI
# Tesztesetek száma: 4

# Source: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
Feature: Upgrade Install AOO on Linux

Scenario: Perform an upgrade installation of Apache OpenOffice on Linux
  Given the Apache OpenOffice installation file is downloaded
  When I launch the unpacking and installation program
  Then the Installation Preparation window is displayed
  And I click Next
  Then the Select Folder window is displayed
  When I accept or enter the destination folder and click Unpack
  Then the AOO 4.x Installation Wizard is displayed
  And I click Next
  Then the Customer Information window appears
  When I complete the Customer Information form and click Next
  Then the Setup Type window is displayed
  When I select a setup type and click Next
  Then the Ready to Install the Program window is displayed
  When I configure the version upgrade options for the current version
  And I click Install
  Then the installation process completes and the Installation Wizard Completed window is displayed
  When I click the Finish button
  Then AOO is installed on the system
  And I launch AOO from the desktop shortcut or startup group item
  Then AOO is launched successfully

# Source: AOOTest-2183_Clean_Install_AOO_on_Linux.html
Feature: Clean Install AOO on Linux

  Scenario: Clean Install AOO on Linux
    Given the Apache OpenOffice installation file has been downloaded
    When I launch the unpacking and installation program
    Then the Installation Preparation window is displayed
    And I click Next
    Then the Select Folder window is displayed
    And I accept or enter the destination folder name
    And I click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    And I click Next
    Then the Customer Information window appears
    And I complete the Customer Information form
    And I click Next
    Then the Setup Type window is displayed
    And I select a setup type and click Next
    Then the Ready to Install the Program window is displayed
    And I click Install
    Then the Installation Wizard Completed window is displayed
    And I click the Finish button
    Then AOO is installed on the system
    And I launch AOO from the desktop shortcut or startup group item
    Then AOO is launched successfully

# Source: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
Feature: Upgrade Install AOO on Windows

  Background:
    Given there are older product versions installed already

  Scenario Outline: Upgrade OpenOffice for Windows
    Given I launch the Apache OpenOffice unpacking and installation program
    Then the Installation Preparation window is displayed
    When I click Next
    Then the Select Folder window is displayed
    When I accept or enter the destination folder and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type and click Next
    Then the Ready to Install the Program window is displayed
    When I configure the installation options for version "<version_type>" and click Install
    Then the installation process completes and the Installation Wizard Completed window is displayed
    And the system reflects the expected configuration for "<version_type>"
    When I click the Finish button
    And I launch AOO from the desktop shortcut or startup group
    Then AOO is launched successfully

    Examples:
      | version_type          |
      | Remove 3.x            |
      | Keep 3.x and add 4.x  |
      | Upgrade 4.x point     |

# Source: AOOTest-2181_Clean_Install_AOO_on_Windows.html
Feature: Clean Install Apache OpenOffice 4.x on Windows

Background:
Given there are no older versions of Apache OpenOffice installed
But if older versions exist, they must be uninstalled

Scenario: Perform a clean installation of Apache OpenOffice 4.x
Given the Apache OpenOffice 4.x installer file is downloaded
When I launch the unpacking and installation program
Then the Installation Preparation window is displayed
And I click Next
Then the Select Folder window is displayed
When I accept the destination folder and click Unpack
Then the AOO 4.x Installation Wizard is displayed
And I click Next
Then the Customer Information window appears
When I complete the Customer Information form and click Next
Then the Setup Type window is displayed
When I select a setup type and click Next
Then the Ready to Install the Program window is displayed
When I click Install to begin the installation process
Then the Installation Wizard Completed window is displayed
When I click the Finish button
Then AOO is installed on the system
When I launch AOO from the desktop shortcut or startup group
Then AOO is successfully launched

