# Csoport: 97
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1972_Footnotes_Endnotes_StartAt.html
# Teszt: AOOTest-1807_Font_color.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-1989_Animation-Extrance-Dissolve_in_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: OOXML Support Verification in AOO

  Scenario Outline: Verify OOXML animation and formatting compatibility
    Given I have an apache.org account to access sample document "<document_url>"
    When I open the document in "<application>"
    And I perform the documented animation or display action
    Then the result in AOO should be consistent with the original application

    Examples:
      | document_url | application |
      | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx | MS PowerPoint 2007 |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | MS Word 2007 |
      | FFCMS2007FFCSW_CharacterStyle_Font0000.docx  | MS Word 2007 |
      | FFCMS2007FFCSD_Animation_Dissolve0010.pptx   | MS PowerPoint 2007 |
      | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx | MS PowerPoint 2007 |

  Scenario: Verify Writer Chart Title Alignment formatting
    Given I have a new text document
    And I create a chart in the document
    When I open the Titles dialog via Insert menu
    And I input "This case" in the X axis field and confirm
    And I right click the title and open Format Title
    And I switch to the Alignment tab
    And I set the Degrees to "135" and press Reset
    And I check the Vertically stacked box and press OK
    Then the Secondary X Axis Title dialog should close correctly
    When I open Format Selection via Format menu
    And I press Cancel
    Then the Secondary X Axis Title dialog should close correctly
