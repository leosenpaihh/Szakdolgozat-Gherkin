# Csoport: 171
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1948_Cross_reference_heading.html
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html

Feature: OOXML Support Tests

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Cross reference in AOO
    When I open the sample document "<document>" in MS Word 2007
    Then it displays the same between MS Word and AOO Writer

    Examples:
      | document                                           |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx     |

  Scenario outline: Modify Table of Contents (TOC)
    Given I create a new text document
    When I input "<input_text>"
    And I assign "<heading1>" style to the first paragraph
    And I assign "<heading2>" style to the second paragraph
    And I click "Insert - Index and Tables - Indexes and Tables..."
    And I click the OK button
    And I change the second paragraph style to "<new_heading>"
    And I right click on the TOC and select "Update"
    Then the TOC updates correctly

    Examples:
      | input_text              | heading1   | heading2   | new_heading |
      | two paragraphs          | Heading 1  | Heading 2  | Heading 3   |

  Scenario Outline: Animation effect in AOO
    When I open the sample document "<presentation>" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | presentation                                       |
      | FFCMS2007FFCSD_Animation_GrowShrink0010.pptx       |
