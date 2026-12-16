# Cluster: 27
# AI: GEMINI
# Tesztesetek száma: 4

Feature: Apache OpenOffice Installation

  Scenario Outline: Install Apache OpenOffice
    Given the environment has <existing_version> installed
    When I launch the Apache OpenOffice installation program
    Then the Installation Preparation window is displayed
    And I click Next to see the Select Folder window
    And I accept or enter the folder name and click Unpack
    And the AOO 4.x Installation Wizard is displayed
    And I click Next to reach the Customer Information window
    And I complete the Customer Information form and click Next
    And the Setup Type window is displayed
    And I select <setup_type> and click Next
    And the Ready to Install the Program window is displayed
    And I click Install to proceed
    And the Installation Wizard Completed window is displayed
    And I click the Finish button
    And I launch AOO from the desktop shortcut or startup group
    Then AOO is launched successfully

    Examples:
      | existing_version | setup_type |
      | None             | Typical    |
      | None             | Custom     |
      | 3.x              | Typical    |
      | 4.x              | Typical    |

  Scenario: Upgrade Apache OpenOffice on Windows
    Given there are older product versions installed already
    When I launch the Apache OpenOffice installation program
    Then the Installation Preparation window is displayed
    And I click Next to see the Select Folder window
    And I accept or enter the folder name and click Unpack
    And the AOO 4.x Installation Wizard is displayed
    And I click Next to reach the Customer Information window
    And I complete the Customer Information form and click Next
    And the Setup Type window is displayed
    And I select a setup type and click Next
    And the Ready to Install the Program window is displayed
    And I choose to remove or keep older versions and click Install
    And the Installation Wizard Completed window is displayed
    And I click the Finish button
    And I launch AOO from the desktop shortcut or startup group
    Then AOO is launched successfully