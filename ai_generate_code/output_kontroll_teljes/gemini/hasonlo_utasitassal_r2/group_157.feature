# Csoport: 157
# Feltetel: hasonlo_utasitassal_r2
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

Feature: Support for OOXML Spin Emphasis Animation in AOO

  Background:
    Given I have an apache.org account to access sample test data

  Scenario Outline: Verify MS PowerPoint Basic Spin Emphasis Animation support in AOO
    When I open the sample document "<filename>" in AOO
    Then it should be opened successfully
    And playing the slideshow in AOO should display the same animation effect as in MS PowerPoint

    Examples:
      | filename                          |
      | FFCMS2007FFCSD_Animation_Spin0060 |
      | FFCMS2007FFCSD_Animation_Spin0100 |
      | FFCMS2007FFCSD_Animation_Spin0050 |
      | FFCMS2007FFCSD_Animation_Spin0040 |
      | FFCMS2007FFCSD_Animation_Spin0010 |
      | FFCMS2007FFCSD_Animation_Spin0030 |
      | FFCMS2007FFCSD_Animation_Spin0020 |
      | FFCMS2007FFCSD_Animation_Spin0070 |
      | FFCMS2007FFCSD_Animation_Spin0080 |
      | FFCMS2007FFCSD_Animation_Spin0090 |
