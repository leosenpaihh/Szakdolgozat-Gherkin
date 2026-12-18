# Csoport: 171
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1948_Cross_reference_heading.html
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html

Feature: Cross-reference and Animation support in AOO

  @AOOTest-1948
  Scenario: Check OOXML(MS Word) support with feature Cross reference(heading) in AOO
    Given I have an apache.org account to access the sample document
    When I open the document "MS2007FFCSW_CrossReference_Bookmark0000.docx" in MS Word 2007
    And I open the same document in AOO
    Then AOO opens the document successfully
    And the cross-reference bookmark displays the same in AOO Writer as in MS Word 2007

  @AOOTest-657
  Scenario: Default jumping TOC - Modify the TOC
    Given I have a new text document
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    And I insert an Index and Table via the menu
    And I change the second paragraph style to Heading 3
    And I right click on the TOC and select Update
    Then the TOC updates correctly and the Heading 2 changes to Heading 3

  @AOOTest-1841
  Scenario: Check OOXML(MS PowerPoint) support with feature Grow/Shrink Both Direction Tiny Amount Basic Emphasis Animation Effect in AOO
    Given I have an apache.org account to access the sample document
    When I open the document "FFCMS2007FFCSD_Animation_GrowShrink0010.pptx" in MS PowerPoint 2007
    And I play the animation in MS PowerPoint 2007
    And I open the document in AOO
    And I play the animation in AOO Impress
    Then the animation effect displays the same between MS PowerPoint and AOO Impress
