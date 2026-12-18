# Csoport: 116
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html

Feature: Apache OpenOffice TOC and Installation Management

Scenario: Verify Built-in Distinctive TOC style compatibility
Given a document with Built-in Distinctive TOC style
When I compare the AOO TOC with the MS Word 2003 reference
Then the TOC visual appearance should match the MS Word 2003 reference
And Ctrl+Click on a TOC entry should jump to the corresponding content
When I update the TOC
Then the TOC content should remain unchanged after the update

Scenario Outline: Upgrade Apache OpenOffice on Windows
Given an existing installation of OpenOffice version <current_version>
When I launch the installation program for version 4.x
And I follow the installation wizard steps to the Ready to Install window
And I select the installation option <upgrade_option>
And I complete the installation process
Then the system should reflect the state <expected_state>
And the application should launch successfully

Examples:
| current_version | upgrade_option | expected_state |
| 3.x | Remove all older product versions | 3.x removed and 4.x installed with single startup/desktop entries |
| 3.x | Keep older versions | Both 3.x and 4.x installed with separate startup/desktop entries |
| 4.x (older) | N/A | Older 4.x removed and latest 4.x installed with updated entries |
