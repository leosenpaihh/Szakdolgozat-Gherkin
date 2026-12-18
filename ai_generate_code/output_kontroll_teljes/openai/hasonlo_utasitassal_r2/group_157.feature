# Csoport: 157
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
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

Feature: OOXML Support for Basic Emphasis Animation Effects in AOO

  Background: 
    Given the user has an apache.org account to access the sample documents

  Scenario Outline: Check OOXML support with Spin Animation
    When the user opens the sample document "<document>" in MS PowerPoint 2007
    And plays it using the main menu (or presses F5)
    Then the animation effect should be visible
    When the user opens it in AOO
    Then it can be opened successfully
    When the user plays it in AOO using the main menu (or presses F5)
    Then it displays the same animation as in MS PowerPoint

    Examples:
      | document                                     |
      | FFCMS2007FFCSD_Animation_Spin0060.pptx     |
      | FFCMS2007FFCSD_Animation_Spin0100.pptx     |
      | FFCMS2007FFCSD_Animation_Spin0050.pptx     |
      | FFCMS2007FFCSD_Animation_Spin0040.pptx     |
      | FFCMS2007FFCSD_Animation_Spin0010.pptx     |
      | FFCMS2007FFCSD_Animation_Spin0030.pptx     |
      | FFCMS2007FFCSD_Animation_Spin0020.pptx     |
      | FFCMS2007FFCSD_Animation_Spin0070.pptx     |
      | FFCMS2007FFCSD_Animation_Spin0080.pptx     |
      | FFCMS2007FFCSD_Animation_Spin0090.pptx     |
