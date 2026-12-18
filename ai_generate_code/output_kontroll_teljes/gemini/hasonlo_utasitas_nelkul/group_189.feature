# Csoport: 189
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: AOO Impress OOXML Emphasis Animation Support

  Background:
    Given I have access to the Apache SVN repository for AOO test data

  Scenario Outline: Verify OOXML Emphasis Animation Effect in AOO Impress
    Given I have opened the document <filename> in MS PowerPoint 2007
    When I play the presentation in MS PowerPoint 2007 to observe the animation
    And I open the document <filename> in AOO Impress
    Then the document should open successfully
    And playing the presentation in AOO Impress should display the same animation as in MS PowerPoint

    Examples:
      | filename |
      | FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0130.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0120.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0110.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0010.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx |
