# Csoport: 157
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html
# Teszt: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
# Teszt: AOOTest-1877_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Effect.html
# Teszt: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html
# Teszt: AOOTest-1852_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Quarter_Spin_Amount_Effect.html
# Teszt: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-1879_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-1880_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-1881_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Two_Spins_Amount_Effect.html

Feature: OOXML PowerPoint Emphasis Animation Support

  Background:
    Given I have access to the Apache OpenOffice test data repository

  Scenario Outline: Verify Basic Spin Emphasis Animation effects in AOO Impress
    Given I have the sample document <filename> from the SVN repository
    When I open the document in AOO Impress
    Then it should open successfully
    And playing the presentation displays the same animation effect as seen in MS PowerPoint

    Examples:
      | filename |
      | FFCMS2007FFCSD_Animation_Spin0060.pptx |
      | FFCMS2007FFCSD_Animation_Spin0100.pptx |
      | FFCMS2007FFCSD_Animation_Spin0050.pptx |
      | FFCMS2007FFCSD_Animation_Spin0040.pptx |
      | FFCMS2007FFCSD_Animation_Spin0010.pptx |
      | FFCMS2007FFCSD_Animation_Spin0030.pptx |
      | FFCMS2007FFCSD_Animation_Spin0020.pptx |
      | FFCMS2007FFCSD_Animation_Spin0070.pptx |
      | FFCMS2007FFCSD_Animation_Spin0080.pptx |
      | FFCMS2007FFCSD_Animation_Spin0090.pptx |
