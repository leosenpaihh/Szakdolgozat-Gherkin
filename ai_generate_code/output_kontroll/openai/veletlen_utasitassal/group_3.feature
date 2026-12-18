# Csoport: 3
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1769_Bookmarks-Show_Not_Show.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-1786_Animation-Emphasis-Basic-Underline_Effect.html
# Teszt: AOOTest-175_PureText-Font_Size.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html

Feature: OOXML Support and Formatting Verification

  Background:
    Given the user has an apache.org account to access required sample documents

  Scenario Outline: Check OOXML support and functionality
    Given Open the sample document <document> in <application>
    Then it can be opened successfully
    When Play it by main menu (or press F5)
    Then it displays same between <application> and AOO

    Examples:
      | document                                               | application         |
      | MS2007FFCSW_Bookmark_Bookmark0000.docx                | MS Word 2007       |
      | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx       | MS PowerPoint 2007 |
      | FFCMS2007FFCSD_Animation_40.pptx                       | MS PowerPoint 2007 |

  Scenario: Verify Built-in TOC styles
    Given Sample file is available at http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9
    When Check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well

  Scenario: Test font size functionality
    Given a new writer document
    When input some text and set font size for the text
    Then setting is successful
    When save to odt, close and reopen to check the font size
    Then it is the same as setting in step 2
    When save to doc, close and reopen to check the font size
    Then it is the same as setting in step 2
    And close AOO successfully

  Scenario: Verify number format code application
    Given New a spreadsheet
    When Enter a decimal into one cell, then select the cell
    And Enter 'Format Cells' dialog and activate Numbers tab
    Then Category should be General as default
    When Change category
    Then Category is changed, and related format code displays in Format code field
    When Enter your format code using #/0/? into Format code field
    Then Customized format code is entered and preview updates properly
    When Make sure the customized format code is not duplicated and click Add button
    Then New format is added into format list
    When Click OK button
    Then New format should be properly applied
    When Repeat above steps several times
    Then Specific format should be properly applied
    When Undo and redo several times
    Then Undo and redo should perform properly and customized format codes should not be removed
    When Save and close file
    Then File should be saved properly
    When Open the file
    Then File should open successfully
