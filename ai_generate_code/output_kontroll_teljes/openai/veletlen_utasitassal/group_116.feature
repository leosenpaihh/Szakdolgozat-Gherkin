# Csoport: 116
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html

Feature: Verify OpenOffice functionalities

Background:
  Given there are older product versions installed already

Scenario Outline: Verify Built-in TOC styles
  When I open the sample file "<SampleFile>"
  And I check the TOC in the first page
  Then the TOC in AOO is same with that in MS Word 2003
  And the jump function works well
  And I update the TOC
  Then the TOC after update is same as before update

  Examples:
    | SampleFile                                             |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4 |

Scenario: Upgrade OpenOffice for Windows
  When I navigate to the Apache OpenOffice file I downloaded
  And I launch the unpacking and installation program
  Then the Installation Preparation window is displayed
  When I click Next
  Then the Select Folder window is displayed
  When I accept the destination folder name and click Unpack
  Then the AOO 4.x Installation Wizard is displayed
  When I click Next
  Then the Customer Information window appears
  When I complete the Customer Information form and click Next
  Then the Setup Type window is displayed
  When I select a setup type and click Next
  Then the Ready to Install the Program window is displayed
  When I click the Back button to return to previous windows or click Install to begin the installation process
  Then the Installation Wizard Completed window is displayed
  And if the current version is 3.x, I do one of the following and click Install
    | Option                                                   |
    | Remove all older product versions                        |
    | Deselect Remove all older product versions               |
  And if the current version is 4.x, but is older than the point version I want to install, I click Install
  Then AOO is installed on my system
  When I launch AOO either from desktop shortcut or from startup group item
  Then AOO is launched
