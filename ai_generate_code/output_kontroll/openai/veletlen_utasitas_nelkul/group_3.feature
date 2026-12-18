# Csoport: 3
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1769_Bookmarks-Show_Not_Show.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-1786_Animation-Emphasis-Basic-Underline_Effect.html
# Teszt: AOOTest-175_PureText-Font_Size.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html

Feature: OOXML Support in Apache OpenOffice

  Background: 
    Given I have an apache.org account to get sample documents

  Scenario: Bookmark display consistency between MS Word and Apache OpenOffice
    Given Open the sample document "MS2007FFCSW_Bookmark_Bookmark0000.docx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/bookmark/) in MS Word 2007
    When I display the bookmark indicators
    Then I should see the bookmark indicators displayed as expected
    When I open it in AOO
    Then it can be opened successfully
    When I check the bookmarks to compare
    Then it displays the same between MS Word and AOO Writer

  Scenario: Verify built-in TOC styles match MS Word 2003
    Given I have a sample file at "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9"
    When I check the TOC on the first page and compare it with that in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    And the jump function should work properly

  Scenario: Check Checkerboard Down Direction Effect in AOO Impress
    Given Open the sample document "FFCMS2007FFCSD_Animation_Checkerboard0020.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Check Underline Basic Emphasis Animation Effect in AOO Impress
    Given Open the sample document "FFCMS2007FFCSD_Animation_40.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Font size functionality in document
    Given I open AOO
    When I create a new writer document
    Then it should be new successfully
    When I input some text and set font size for the text
    Then setting should be successful
    When I save to odt, close and reopen to check the font size
    Then it should be the same as setting in the previous step
    When I save to doc, close and reopen to check the font size
    Then it should be the same as setting in the previous step
    When I close AOO
    Then it should close successfully

  Scenario: Verify text and cell properties for numbers and format codes
    Given I create a new spreadsheet
    Then the new spreadsheet should be created
    When I enter a decimal into one cell and select the cell
    And I enter 'Format Cells' dialog and activate Numbers tab
    Then the category should be General as default
    When I change the category
    Then the category should be changed and related format code should display
    When I enter my format code into the Format code field
    Then the customized format code should be entered
    When I click the Add button
    Then the new format should be added into the format list
    When I click OK button
    Then the new format should be properly applied
    When I repeat the previous steps several times
    Then it should work as expected
    When I enter a decimal into one cell and select the cell
    And I apply a customized format via dialog
    Then the specific format should be properly applied
    When I undo several times and then redo several times
    Then it should perform properly showing customized format codes are not removed
    When I save and close the file
    Then the file should be saved properly
    When I open the file
    Then it should be opened successfully
