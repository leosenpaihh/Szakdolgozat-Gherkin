# Csoport: 77
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1943_Cross_referencebookmark.html

Feature: OOXML Support in Apache OpenOffice

  Scenario: Check OOXML MS PowerPoint support for 75% Amount Transparency Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Transparency0030.pptx from the OOXML MS PowerPoint 2007 animation test data
    When the sample document is opened in MS PowerPoint 2007 and played by main menu or pressing F5
    And the sample document is opened in AOO Impress
    And the presentation is played by main menu or pressing F5
    Then the animation effect displays the same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML MS Word support for Cross reference bookmark
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the OOXML MS Word 2007 cross reference test data
    When the sample document is opened in MS Word 2007
    And the sample document is opened in AOO Writer
    And the bookmark as cross reference is checked
    Then the display is the same between MS Word and AOO Writer
