# Csoport: 97
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1972_Footnotes_Endnotes_StartAt.html
# Teszt: AOOTest-1807_Font_color.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-1989_Animation-Extrance-Dissolve_in_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: OOXML Support in Apache OpenOffice

  Background:
    Given an apache.org account is available to access sample documents

  Scenario Outline: OOXML Animation Emphasis Effects in AOO Impress
    Given the sample document <document> from svn <svn_path> is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5, it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document | svn_path |
      | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Dissolve0010.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |

  Scenario: OOXML Footnotes and Endnotes StartAt in AOO Writer
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the bookmark as cross reference is checked in both MS Word and AOO Writer
    And it displays the same between MS Word and AOO Writer

  Scenario: OOXML Font Color in AOO Writer
    Given the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from svn https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_color/ is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the character styles are checked in both MS Word and AOO Writer
    And it displays the same between MS Word and AOO Writer

  Scenario: Writer Chart Title Format Dialog Alignment
    Given a new text document is created
    And a chart of any type is created in the new document
    When the item via Main Menu Insert Titles is chosen
    Then the dialog 'Titles' shows up correctly
    When 'This case' is input in the input field 'X axis' in Secondary Axes
    And the push button 'OK' is pressed
    Then the dialog closes correctly
    When the new created title is picked up and right clicked
    Then the context menu shows up correctly
    When the item 'Format Title...' is chosen
    Then the dialog 'Secondary X Axis Title' shows up correctly
    When the tab page 'Alignment' is switched to
    And '135' is input in the spin box 'Degrees'
    And the push button 'Reset' is pressed
    Then the modification in the Degrees spin box is dropped
    When the check box 'Vertically stacked' is checked
    And the push button 'OK' is pressed
    Then the dialog 'Secondary X Axis Title' closes correctly
    When the item via Main Menu Format Format Selection is chosen
    Then the dialog 'Secondary X Axis Title' should show up correctly
    When the push button 'Cancel' is pressed
    Then the dialog 'Secondary X Axis Title' closes correctly
