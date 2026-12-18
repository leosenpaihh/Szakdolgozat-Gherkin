# Csoport: 3
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html

Feature: OOXML MS PowerPoint Basic Emphasis Animation Support in AOO

  Background:
    Given I have access to the Apache SVN repository for OOXML test data

  Scenario Outline: Check OOXML support for Basic Emphasis Animation Effects in AOO
    Given the sample document "<filename>" exists in the SVN repository
    When I open the document in AOO Impress
    Then the document should be opened successfully
    And playing the animation by main menu or F5 should display the same effect as seen in MS PowerPoint 2007

    Examples:
      | filename                                      |
      | FFCMS2007FFCSD_Animation_Transparency0030.pptx |
      | FFCMS2007FFCSD_Animation_Transparency0040.pptx |
      | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx|
      | FFCMS2007FFCSD_Animation_Transparency0020.pptx |
      | FFCMS2007FFCSD_Animation_Transparency0010.pptx |
      | FFCMS2007FFCSD_Animation_Teeter0020.pptx       |
