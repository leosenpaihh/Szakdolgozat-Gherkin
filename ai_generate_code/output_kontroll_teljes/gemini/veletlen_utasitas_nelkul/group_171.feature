# Csoport: 171
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1948_Cross_reference_heading.html
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html

Feature: OpenOffice Test Automation

  Scenario: AOOTest-1948 Cross reference heading support
    Given I have an apache.org account
    And I have the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx
    When I open the document in MS Word 2007
    And I open the document in AOO
    Then it should open successfully
    And the bookmark cross reference display should be the same between MS Word and AOO Writer

  Scenario: AOOTest-657 Default jumping TOC Modify the TOC
    Given I have a new text document
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style
    And I assign the second paragraph to Heading 2 style
    And I click Insert, Index and Tables, Indexes and Tables
    And I click OK button
    Then a default Index and Table should be inserted correctly
    When I change the second paragraph style to Heading 3
    And I right click on the TOC and select Update
    Then the TOC should update correctly showing the change to Heading 3

  Scenario: AOOTest-1841 Animation Emphasis Basic Grow Shrink Both Direction Tiny Amount Effect
    Given I have an apache.org account
    And I have the sample document FFCMS2007FFCSD_Animation_GrowShrink0010.pptx
    When I open the document in MS PowerPoint 2007
    And I play the animation
    And I open the document in AOO
    Then it should open successfully
    And the animation effect should be the same between MS PowerPoint and AOO Impress
