# Csoport: 3
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html

Feature: OOXML Support for Emphasis Animation Effects in AOO

  Background: 
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support for Emphasis Animation Effect
    Given I open the sample document <document> in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I should see the animation effect
    Given I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Examples:
    | document                                                            |
    | FFCMS2007FFCSD_Animation_Transparency0030.pptx                      |
    | FFCMS2007FFCSD_Animation_Transparency0040.pptx                      |
    | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx                   |
    | FFCMS2007FFCSD_Animation_Transparency0020.pptx                      |
    | FFCMS2007FFCSD_Animation_Transparency0010.pptx                      |
    | FFCMS2007FFCSD_Animation_Teeter0020.pptx                            |
