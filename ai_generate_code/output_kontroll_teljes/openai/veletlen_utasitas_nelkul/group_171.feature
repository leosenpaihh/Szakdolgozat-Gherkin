# Csoport: 171
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1948_Cross_reference_heading.html
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html

Feature: OOXML Support Testing

  Background:
    Given I have an apache.org account to get sample documents

  Scenario: Check OOXML(MS Word) support with feature Cross reference(heading)
    When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" in MS Word 2007
    Then I should see the document opened successfully
    When I open the same document in AOO
    Then it can be opened successfully
    When I check the bookmark as cross reference
    Then the display in step 2 should be the same as display in step 1

  Scenario: Default jumping TOC modification
    Given I open a new text document
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    Then it should assign correctly
    When I click "Insert)Index and Tables)Indexes and Tables..."
    Then the Insert Index/Table dialog should pop up
    When I click the OK button
    Then a default Index and Table should be inserted correctly
    When I change the second paragraph style to Heading 3
    And I right click on the TOC and select Update menu item
    Then the TOC should update correctly with Heading 2 changing to Heading 3 in the TOC item

  Scenario: Check OOXML(MS PowerPoint) support with feature Grow/Shrink Both Direction Tiny Amount Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_GrowShrink0010.pptx" in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I should see the animation effect
    When I open the same document in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it should display the same between MS PowerPoint and AOO Impress
