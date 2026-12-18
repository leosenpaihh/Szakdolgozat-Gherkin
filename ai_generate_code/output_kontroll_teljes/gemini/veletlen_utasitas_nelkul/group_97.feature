# Csoport: 97
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1972_Footnotes_Endnotes_StartAt.html
# Teszt: AOOTest-1807_Font_color.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-1989_Animation-Extrance-Dissolve_in_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: Apache OpenOffice OOXML Support and Functionality Testing

  Scenario: AOOTest-1849 Check OOXML support with Grow/Shrink Vertical Direction Huge Amount Basic Emphasis Animation Effect
    Given the user has an apache.org account
    When the user opens FFCMS2007FFCSD_Animation_GrowShrink0140.pptx in MS PowerPoint 2007 and plays the animation
    And the user opens the same document in AOO
    Then the document should open successfully
    And the animation effect should be the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1972 Check OOXML support with Footnotes and Endnotes StartAt feature
    Given the user has an apache.org account
    When the user opens MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    And the user opens the same document in AOO
    Then the document should open successfully
    And the display of bookmarks as cross references should be identical between MS Word and AOO Writer

  Scenario: AOOTest-1807 Check OOXML support with Font color feature
    Given the user has an apache.org account
    When the user opens FFCMS2007FFCSW_CharacterStyle_Font0000.docx in MS Word 2007
    And the user opens the same document in AOO
    Then the document should open successfully
    And the character styles should display the same between MS Word and AOO Writer

  Scenario: AOOTest-646 Verify Writer Chart Title Format Alignment dialog functionality
    Given a new Text Document
    And a chart with any type is created in the document
    When the user accesses the Titles dialog via Main Menu Insert Titles
    And the user inputs This case in the X axis field for Secondary Axes
    And the user presses the OK button
    And the user selects the created title and opens Format Title via context menu
    And the user switches to the Alignment tab
    And the user inputs 135 in the Degrees spin box
    And the user presses the Reset button
    And the user checks the Vertically stacked check box
    And the user presses the OK button
    Then the dialogs should close correctly after each modification
    And the Format Title dialog should open when triggered via Format Selection

  Scenario: AOOTest-1989 Check OOXML support with Dissolve in Entrance Animation Effect
    Given the user has an apache.org account
    When the user opens FFCMS2007FFCSD_Animation_Dissolve0010.pptx in MS PowerPoint 2007 and plays the animation
    And the user opens the same document in AOO
    Then the document should open successfully
    And the animation effect should be the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1850 Check OOXML support with Grow/Shrink Vertical Direction Basic Emphasis Animation Effect
    Given the user has an apache.org account
    When the user opens FFCMS2007FFCSD_Animation_GrowShrink0150.pptx in MS PowerPoint 2007 and plays the animation
    And the user opens the same document in AOO
    Then the document should open successfully
    And the animation effect should be the same between MS PowerPoint and AOO Impress
