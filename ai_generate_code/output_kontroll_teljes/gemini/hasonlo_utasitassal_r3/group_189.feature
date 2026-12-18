# Csoport: 189
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: OOXML Animation Emphasis Support in Apache OpenOffice

  Background:
    Given I have an apache.org account to access the test data repository
    And the sample document is located at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis

  Scenario Outline: Verify OOXML Basic Emphasis Animation Effects in AOO
    Given I open the document "<file_name>" in MS PowerPoint 2007
    When I play the presentation
    Then I observe the animation effect
    And I open the document "<file_name>" in AOO Impress
    Then it should be opened successfully
    And playing the presentation in AOO Impress displays the same animation effect as MS PowerPoint

    Examples:
      | file_name                                    |
      | FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx    |
      | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx     |
      | FFCMS2007FFCSD_Animation_GrowShrink0130.pptx     |
      | FFCMS2007FFCSD_Animation_GrowShrink0120.pptx     |
      | FFCMS2007FFCSD_Animation_GrowShrink0110.pptx     |
      | FFCMS2007FFCSD_Animation_GrowShrink0010.pptx     |
      | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx     |
