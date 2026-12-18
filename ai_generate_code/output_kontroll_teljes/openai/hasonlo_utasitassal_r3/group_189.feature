# Csoport: 189
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: OOXML(MS PowerPoint) Support for Basic Emphasis Animation Effects in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario Outline: Check OOXML (MS PowerPoint) support with Basic Emphasis Animation Effect
    When I open the sample document <sample_document> in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect

    When I open it in AOO
    Then it can be opened successfully

    When I play it by main menu (or press F5)
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Examples:
    | sample_document                                           |
    | FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx         |
    | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx           |
    | FFCMS2007FFCSD_Animation_GrowShrink0130.pptx           |
    | FFCMS2007FFCSD_Animation_GrowShrink0120.pptx           |
    | FFCMS2007FFCSD_Animation_GrowShrink0110.pptx           |
    | FFCMS2007FFCSD_Animation_GrowShrink0010.pptx           |
    | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx           |
