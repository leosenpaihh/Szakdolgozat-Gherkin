# Csoport: 116
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html

Feature: Apache OpenOffice Test Cases

  Scenario: Verify Built-in TOC Distinctive style
    Given a sample file "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4" is available
    When I check the TOC in the first page
    Then the TOC should look the same as the MS Word 2003 reference
    And the jump function should work by using Ctrl+Click on a TOC entry
    When I update the TOC
    Then the TOC after update should be the same as before update

  Scenario Outline: Upgrade Install AOO on Windows
    Given there are older product versions installed already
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
    When I select setup type <setup_type> and click Next
    Then the Ready to Install the Program window is displayed
    When I select upgrade option <upgrade_option> and click Install
    Then the installation process completes and the Installation Wizard Completed window is displayed
    When I click the Finish button
    Then AOO is installed on my system
    When I launch AOO from desktop shortcut or startup group
    Then AOO is launched successfully

    Examples:
      | setup_type | upgrade_option |
      | Typical    | remove_3x      |
      | Typical    | keep_3x        |
      | Custom     | remove_3x      |
      | Custom     | keep_3x        |
