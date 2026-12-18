# Csoport: 54
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html

Feature: OOXML MS PowerPoint Basic Emphasis Animation Effect Support in AOO

  Scenario: AOOTest-1915 Verify 100% Amount Transparency Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Transparency0040.pptx is opened in MS PowerPoint 2007
    And the animation effect is played and observed in MS PowerPoint 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or pressing F5 in AOO
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1878 Verify Spin CounterClockwise Direction Quarter Spin Amount Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0060.pptx is opened in MS PowerPoint 2007
    And the animation effect is played and observed in MS PowerPoint 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or pressing F5 in AOO
    Then it displays the same between MS PowerPoint and AOO Impress
