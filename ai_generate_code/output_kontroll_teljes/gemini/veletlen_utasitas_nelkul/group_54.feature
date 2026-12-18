# Csoport: 54
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html

Feature: OOXML PowerPoint Animation Emphasis Support

  Scenario: AOOTest-1915 Check OOXML support with 100% Amount Transparency Basic Emphasis Animation Effect
    Given the user has access to the sample document FFCMS2007FFCSD_Animation_Transparency0040.pptx from the Apache SVN repository
    When the document is opened in MS PowerPoint 2007 and played
    And the document is opened in AOO Impress
    Then it should open successfully
    And playing the document in AOO Impress should display the same animation effect as in MS PowerPoint

  Scenario: AOOTest-1878 Check OOXML support with Spin CounterClockwise Direction Quarter Spin Amount Basic Emphasis Animation Effect
    Given the user has access to the sample document FFCMS2007FFCSD_Animation_Spin0060.pptx from the Apache SVN repository
    When the document is opened in MS PowerPoint 2007 and played
    And the document is opened in AOO Impress
    Then it should open successfully
    And playing the document in AOO Impress should display the same animation effect as in MS PowerPoint
