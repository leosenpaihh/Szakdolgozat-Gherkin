# Cluster: 27
# AI: DEEPSEEK
# Tesztesetek száma: 4

Feature: Apache OpenOffice Installation

  Scenario Outline: Install AOO on <platform> with <installType>
    Given the Apache OpenOffice installer file has been downloaded
    When I navigate to the downloaded file and launch the unpacking and installation program
    Then the Installation Preparation window is displayed
    When I click Next
    Then the Select Folder window is displayed
    When I accept the destination folder and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type and click Next
    Then the Ready to Install the Program window is displayed
    When I click Install to begin the installation
    Then the Installation Wizard Completed window is displayed
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO from the desktop shortcut or startup group item
    Then AOO is launched

    Examples:
      | platform | installType |
      | Linux    | clean       |
      | Linux    | upgrade     |
      | Windows  | clean       |

  Scenario Outline: Upgrade AOO on Windows with existing version <currentVersion>
    Given there are older product versions installed
    And the current version is <currentVersion>
    When I navigate to the downloaded file and launch the unpacking and installation program
    Then the Installation Preparation window is displayed
    When I click Next
    Then the Select Folder window is displayed
    When I accept the destination folder and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type and click Next
    Then the Ready to Install the Program window is displayed
    When I choose to <action> and click Install
    Then <expectedResult>
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO from the desktop shortcut or startup group item
    Then AOO is launched

    Examples:
      | currentVersion | action                                          | expectedResult                                                                                       |
      | 3.x            | remove all older product versions               | AOO 3.x is removed and 4.x is installed with shortcuts referring to 4.x                              |
      | 3.x            | keep older product versions                     | AOO 4.x is installed alongside 3.x with separate shortcuts for each version                          |
      | 4.x older      | install over the older point version            | the older version is removed and the later version is installed with shortcuts referring to it       |