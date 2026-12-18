# Csoport: 116
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html

Feature: Verify Built-in TOC styles

  Background:
    Given the sample file is available at "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4"

  Scenario: Check the TOC appearance
    Given the current version of AOO is compared with MS Word 2003
    When I check the TOC in the first page
    Then the TOC in AOO should be the same as that in MS Word 2003
    And the jump function should work well
    And Ctrl+Click on TOC entry should jump to the corresponding main content

  Scenario: Update TOC
    Given I have previously checked the TOC
    When I update the TOC
    Then the TOC after update should be the same as before the update


Feature: Upgrade and Install AOO on Windows

  Background:
    Given there are older product versions installed already

  Scenario Outline: Upgrading OpenOffice
    Given I navigate to the Apache OpenOffice file I downloaded
    When I launch the unpacking and installation program
    Then the Installation Preparation window should be displayed
    And I click Next
    Then the Select Folder window should be displayed
    And I accept the destination folder name and click Unpack
    Then the AOO 4.x Installation Wizard should be displayed
    And I click Next
    Then the Customer Information window should appear
    And I complete the Customer Information form and click Next
    Then the Setup Type window should be displayed
    And I select a setup type and click Next
    Then the Ready to Install the Program window should be displayed
    And I can either click Install or the Back button to change my installation options
    When I click Install
    Then the Installation Wizard Completed window should be displayed
    And the AOO should be installed on my system
    And I launch AOO from either the desktop shortcut or startup group item
    Then AOO should be launched successfully

  Examples:
    | Current Version | Action                                                                                               |
    | 3.x             | - To remove 3.x and install 4.x, select Remove all older product versions.                         |
    | 3.x             | - To have both 3.x and 4.x on your computer, deselect Remove all older product versions.           |
    | 4.x             | - The older version will be removed and the later one will be installed.                          |
