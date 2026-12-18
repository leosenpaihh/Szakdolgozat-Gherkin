# Csoport: 171
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1948_Cross_reference_heading.html
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html

Feature: OOXML Cross Reference Heading Support

  Scenario: Open and verify cross reference heading in MS Word 2007 document
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the bookmark cross reference display in AOO Writer is the same as in MS Word

Feature: Default TOC Jumping - Modify the TOC

  Scenario: Modify heading styles and update TOC
    Given a new text document is created
    And two paragraphs are input
    And the first paragraph is assigned Heading 1 style and the second paragraph is assigned Heading 2 style
    When Insert - Index and Tables - Indexes and Tables is clicked
    Then the Insert Index/Table dialog pops up
    When the OK button is clicked
    Then a default Index and Table is inserted correctly
    When the second paragraph style is changed to Heading 3
    And the TOC is right-clicked and Update is selected
    Then the TOC updates correctly and the Heading 2 item changes to Heading 3 in the TOC

Feature: OOXML Grow/Shrink Both Direction Tiny Amount Basic Emphasis Animation Effect Support

  Scenario: Open and verify Grow/Shrink animation effect in MS PowerPoint 2007 document
    Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0010.pptx is opened in MS PowerPoint 2007 and played
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
