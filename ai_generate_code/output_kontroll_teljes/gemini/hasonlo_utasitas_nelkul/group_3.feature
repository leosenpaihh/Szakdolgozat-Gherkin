# Csoport: 3
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html

Feature: OOXML PowerPoint Basic Emphasis Animation Support in AOO

  Scenario Outline: Verify Basic Emphasis Animation Effects in AOO Impress
    Given an Apache account is available to access sample documents from SVN
    And a sample document "<document>" is verified in MS PowerPoint 2007
    When the document is opened in AOO Impress
    Then it should be opened successfully
    And the animation effect should be displayed the same as in MS PowerPoint when played via F5

    Examples:
      | document                                       |
      | FFCMS2007FFCSD_Animation_Transparency0030.pptx |
      | FFCMS2007FFCSD_Animation_Transparency0040.pptx |
      | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx |
      | FFCMS2007FFCSD_Animation_Transparency0020.pptx |
      | FFCMS2007FFCSD_Animation_Transparency0010.pptx |
      | FFCMS2007FFCSD_Animation_Teeter0020.pptx       |
