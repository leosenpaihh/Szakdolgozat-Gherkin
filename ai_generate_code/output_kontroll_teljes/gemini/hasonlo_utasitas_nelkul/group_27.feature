# Csoport: 27
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Apache OpenOffice Installation

  Scenario: Upgrade Install AOO on Linux
    Given I have downloaded the Apache OpenOffice file
    When I launch the unpacking and installation program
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
    When I click Install
    Then the Installation Wizard Completed window is displayed
    And the version is handled according to the upgrade path
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO
    Then AOO is launched successfully

  Scenario: Clean Install AOO on Linux
    Given I have downloaded the Apache OpenOffice file
    When I launch the unpacking and installation program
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
    When I click Install
    Then the Installation Wizard Completed window is displayed
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO
    Then AOO is launched successfully

  Scenario: Upgrade Install AOO on Windows
    Given there are older product versions installed already
    And I have downloaded the Apache OpenOffice file
    When I launch the unpacking and installation program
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
    When I choose the upgrade option and click Install
    Then the Installation Wizard Completed window is displayed
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO
    Then AOO is launched successfully

  Scenario: Clean Install AOO on Windows
    Given there are no older product versions installed
    And I have downloaded the Apache OpenOffice file
    When I launch the unpacking and installation program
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
    When I click Install
    Then the Installation Wizard Completed window is displayed
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO
    Then AOO is launched successfully
