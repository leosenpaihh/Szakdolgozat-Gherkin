# Csoport: 27
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Apache OpenOffice Installation

  Scenario Outline: Install Apache OpenOffice
    Given the environment is "<platform>"
    And the current system state is "<installation_type>"
    When I launch the unpacking and installation program
    And I navigate through the installer by clicking Next
    And I specify the destination folder and click Unpack
    And I complete the Customer Information form
    And I select a "<setup_type>" setup type
    And I click Install to begin the process
    And I perform final installation configurations if applicable
    And I click the Finish button
    Then AOO is installed on the system
    And I can launch AOO from the desktop shortcut or startup group item

    Examples:
      | platform | installation_type | setup_type |
      | Linux    | Upgrade           | Typical    |
      | Linux    | Clean             | Typical    |
      | Windows  | Upgrade           | Typical    |
      | Windows  | Clean             | Typical    |

  Scenario: Specific upgrade configuration for Windows
    Given the platform is Windows
    And there are older product versions installed
    When I reach the Ready to Install the Program window
    Then I can choose to remove existing version 3.x or install 4.x alongside it
    And the installation registry will update to reflect the chosen configuration
