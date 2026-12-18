# Csoport: 3
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html

Feature: OOXML MS PowerPoint Basic Emphasis Animation Support in AOO

  Background:
    Given I have access to the SVN repository at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis

  Scenario Outline: Verify Basic Emphasis Animation Effect compatibility
    Given I open the document "<filename>" in MS PowerPoint 2007
    And I play the animation in MS PowerPoint 2007 to verify the expected effect
    When I open the document "<filename>" in AOO Impress
    Then the document should open successfully
    And playing the animation in AOO Impress should display the same effect as in MS PowerPoint

    Examples:
      | filename                                   |
      | FFCMS2007FFCSD_Animation_Transparency0030.pptx |
      | FFCMS2007FFCSD_Animation_Transparency0040.pptx |
      | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx |
      | FFCMS2007FFCSD_Animation_Transparency0020.pptx |
      | FFCMS2007FFCSD_Animation_Transparency0010.pptx |
      | FFCMS2007FFCSD_Animation_Teeter0020.pptx       |
