# Csoport: 116
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html

Feature: TOC Settings - Built-in Format - Distinctive

Scenario: Verify Distinctive TOC style matches MS Word 2003
  Given a document with a Built-in Distinctive TOC style is opened
  When the TOC on the first page is compared with MS Word 2003
  Then the TOC in AOO is the same as that in MS Word 2003
  And Ctrl+Click on a TOC entry jumps to the corresponding main content

Scenario: Update TOC preserves appearance
  Given a document with a Distinctive TOC is opened
  When the TOC is updated
  Then the TOC after update is the same as before update

Feature: Upgrade Install AOO on Windows

Background:
  Given older product versions are already installed

Scenario Outline: Install AOO 4.x with older version handling
  Given the installation program is launched
  Then the Installation Preparation window is displayed
  When the user clicks Next
  Then the Select Folder window is displayed
  When the user accepts the destination folder and clicks Unpack
  Then the AOO 4.x Installation Wizard is displayed
  When the user clicks Next
  Then the Customer Information window appears
  When the user completes the Customer Information form and clicks Next
  Then the Setup Type window is displayed
  When the user selects a setup type and clicks Next
  Then the Ready to Install the Program window is displayed
  When the user handles older product versions with "<versionOption>" and clicks Install
  Then "<installResult>" is applied
  When the user clicks Finish
  Then AOO is installed on the system
  When the user launches AOO from the desktop shortcut or startup group item
  Then AOO is launched

  Examples:
    | versionOption                              | installResult                                                                                  |
    | Remove all older product versions selected | AOO 3.x is removed and 4.x is installed; shortcuts and Add/Remove entries refer to 4.x         |
    | Remove all older product versions deselected | AOO 4.x is installed alongside 3.x; each version has its own shortcuts and Add/Remove entries |
    | Current version is 4.x older point version | The older version is removed and the later version is installed; entries refer to the later version |
