# Csoport: 189
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: OOXML Animation Emphasis Support in AOO

  Background:
    Given I have access to the Apache OpenOffice SVN repository

  Scenario Outline: Verify MS PowerPoint basic emphasis animation effects in AOO
    Given I have the sample document "<DocumentFile>" from the SVN path "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis"
    When I open and play the document in MS PowerPoint 2007 to observe the animation effect
    And I open the document in AOO Impress
    Then it should open successfully
    And playing the document in AOO Impress should display the same animation effect as in MS PowerPoint

    Examples:
      | DocumentFile                          |
      | FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx   |
      | FFCMS2007FFCSD_Animation_GrowShrink0130.pptx   |
      | FFCMS2007FFCSD_Animation_GrowShrink0120.pptx   |
      | FFCMS2007FFCSD_Animation_GrowShrink0110.pptx   |
      | FFCMS2007FFCSD_Animation_GrowShrink0010.pptx   |
      | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx   |
