# Csoport: 27
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html

Feature: Install Apache OpenOffice on Linux and Windows

  Background: 
    Given the installation package is downloaded

  Scenario Outline: Install AOO on <system_type>
    When <installation_step>
    Then <expected_result>

    Examples:
      | system_type | installation_step                                                                                  | expected_result                                                                                                  |
      | Linux       | Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program | The Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk |
      | Linux       | Click Next                                                                                         | The Select Folder window is displayed                                                                                |
      | Linux       | Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack | Once the files are unpacked, the AOO 4.x Installation Wizard is displayed                                           |
      | Linux       | Click Next                                                                                         | The Customer Information window appears                                                                               |
      | Linux       | Complete Customer Information form and click Next                                                  | The Setup Type window is displayed                                                                                 |
      | Linux       | Select a setup type (Typical or Custom) and click Next                                             | The Ready to Install the Program window is displayed                                                                |
      | Linux       | Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process | Once the installation process is done, the Installation Wizard Completed window is displayed                       |
      | Linux       | Click the Finish button                                                                             | AOO is installed on your system                                                                                     |
      | Linux       | Launch AOO either from desktop shortcut or from startup group item                                   | AOO is launched                                                                                                    |
      | Windows     | Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program | The Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk |
      | Windows     | Click Next                                                                                         | The Select Folder window is displayed                                                                                |
      | Windows     | Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack | Once the files are unpacked, the AOO 4.x Installation Wizard is displayed                                           |
      | Windows     | Click Next                                                                                         | The Customer Information window appears                                                                               |
      | Windows     | Complete Customer Information form and click Next                                                  | The Setup Type window is displayed                                                                                 |
      | Windows     | Select a setup type (Typical or Custom) and click Next                                             | The Ready to Install the Program window is displayed                                                                |
      | Windows     | Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process | Once the installation process is done, the Installation Wizard Completed window is displayed                       |
      | Windows     | Click the Finish button                                                                             | AOO is installed on your system                                                                                     |
      | Windows     | Launch AOO either from desktop shortcut or from startup group item                                   | AOO is launched                                                                                                    |

  Scenario: Upgrade AOO on Windows
    Given There are older product versions installed already
    When Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
    Then The Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk
    When Click Next
    Then The Select Folder window is displayed
    When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
    Then Once the files are unpacked, the AOO 4.x Installation Wizard is displayed
    When Click Next
    Then The Customer Information window appears
    When Complete Customer Information form and click Next
    Then The Setup Type window is displayed
    When Select a setup type (Typical or Custom) and click Next
    Then The Ready to Install the Program window is displayed
    When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
    Then Once the installation process is done, the Installation Wizard Completed window is displayed
    When Click the Finish button
    Then AOO is installed on your system
    When Launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched

  Scenario: Clean Install AOO on Windows
    Given There are no older product versions, if it have, please uninstall them
    When Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
    Then The Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk
    When Click Next
    Then The Select Folder window is displayed
    When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
    Then Once the files are unpacked, the AOO 4.x Installation Wizard is displayed
    When Click Next
    Then The Customer Information window appears
    When Complete Customer Information form and click Next
    Then The Setup Type window is displayed
    When Select a setup type (Typical or Custom) and click Next
    Then The Ready to Install the Program window is displayed
    When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
    Then Once the installation process is done, the Installation Wizard Completed window is displayed
    When Click the Finish button
    Then AOO is installed on your system
    When Launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched
