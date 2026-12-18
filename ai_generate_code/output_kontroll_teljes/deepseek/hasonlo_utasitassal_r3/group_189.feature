# Csoport: 189
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: OOXML Animation Emphasis Effects Support in AOO

  Background:
    Given an Apache.org account is available to obtain the sample document
    And the sample document is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5 to observe the reference behavior

  Scenario Outline: Verify emphasis animation effects display identically between MS PowerPoint and AOO Impress
    When the sample document <document> is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO
    Then it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document                                                  |
      | FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx           |
      | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx             |
      | FFCMS2007FFCSD_Animation_GrowShrink0130.pptx             |
      | FFCMS2007FFCSD_Animation_GrowShrink0120.pptx             |
      | FFCMS2007FFCSD_Animation_GrowShrink0110.pptx             |
      | FFCMS2007FFCSD_Animation_GrowShrink0010.pptx             |
      | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx             |
