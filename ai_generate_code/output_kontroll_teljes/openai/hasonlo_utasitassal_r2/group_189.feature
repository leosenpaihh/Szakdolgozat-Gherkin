# Csoport: 189
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: OOXML Support for Emphasis Animation Effects in AOO

  Background: 
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Check OOXML support for Basic Emphasis Animation Effect in AOO
    When the user opens the sample document "<document>" in MS PowerPoint 2007
    And plays it by main menu (or presses F5)
    Then the animation effect should be seen
    When the user opens the sample document in AOO
    Then it can be opened successfully
    When the user plays it by main menu (or presses F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Examples:
    | document                                                     |
    | FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx           |
    | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx             |
    | FFCMS2007FFCSD_Animation_GrowShrink0130.pptx             |
    | FFCMS2007FFCSD_Animation_GrowShrink0120.pptx             |
    | FFCMS2007FFCSD_Animation_GrowShrink0110.pptx             |
    | FFCMS2007FFCSD_Animation_GrowShrink0010.pptx             |
    | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx             |
