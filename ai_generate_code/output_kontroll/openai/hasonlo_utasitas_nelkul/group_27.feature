# Csoport: 27
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Install Apache OpenOffice on Linux

  Background:
    Given the user navigates to the Apache OpenOffice file downloaded
    And the user launches the unpacking and installation program
  
  Scenario: Upgrade Install AOO on Linux
    When the user clicks Next
    Then the Installation Preparation window is displayed
    And the user accepts the destination folder name or enters a new name
    When the user clicks Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks Install
    Then the Installation Wizard Completed window is displayed
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO
    Then AOO is launched

  Scenario: Clean Install AOO on Linux
    When the user clicks Next
    Then the Installation Preparation window is displayed
    And the user accepts the destination folder name or enters a new name
    When the user clicks Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks Install
    Then the Installation Wizard Completed window is displayed
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO
    Then AOO is launched

Feature: Upgrade and Clean Install Apache OpenOffice on Windows

  Background:
    Given the older product versions are installed
  
  Scenario: Upgrade Install AOO on Windows
    When the user navigates to the Apache OpenOffice file downloaded
    Then the Installation Preparation window is displayed
    When the user clicks Next
    Then the Select Folder window is displayed
    And the user accepts the destination folder name or enters a new name
    When the user clicks Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks Install
    Then the Installation Wizard Completed window is displayed
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO
    Then AOO is launched

  Scenario: Clean Install AOO on Windows
    Given there are no older product versions
    When the user navigates to the Apache OpenOffice file downloaded
    Then the Installation Preparation window is displayed
    When the user clicks Next
    Then the Select Folder window is displayed
    And the user accepts the destination folder name or enters a new name
    When the user clicks Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When the user clicks Next
    Then the Customer Information window appears
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window is displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window is displayed
    When the user clicks Install
    Then the Installation Wizard Completed window is displayed
    When the user clicks the Finish button
    Then AOO is installed on the system
    When the user launches AOO
    Then AOO is launched
