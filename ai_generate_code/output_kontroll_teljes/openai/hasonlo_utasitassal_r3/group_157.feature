# Csoport: 157
# Feltetel: hasonlo_utasitassal_r3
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

Feature: OOXML (MS PowerPoint) Support for Basic Emphasis Animation Effects

  Background:
    Given I have an apache.org account to access the sample documents
  
  Scenario Outline: Check OOXML support for Spin Animation Effects
    When I open the sample document "<document>" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "<animation_file>"
    When I open the same document in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same animation between MS PowerPoint and AOO Impress

  Examples:
    | document                                   | animation_file                                    |
    | FFCMS2007FFCSD_Animation_Spin0060.pptx    | FFCMS2007FFCSD_Animation_Spin0060.avi           |
    | FFCMS2007FFCSD_Animation_Spin0100.pptx    | FFCMS2007FFCSD_Animation_Spin0100.avi           |
    | FFCMS2007FFCSD_Animation_Spin0050.pptx    | FFCMS2007FFCSD_Animation_Spin0050.avi           |
    | FFCMS2007FFCSD_Animation_Spin0040.pptx    | FFCMS2007FFCSD_Animation_Spin0040.avi           |
    | FFCMS2007FFCSD_Animation_Spin0010.pptx    | FFCMS2007FFCSD_Animation_Spin0010.avi           |
    | FFCMS2007FFCSD_Animation_Spin0030.pptx    | FFCMS2007FFCSD_Animation_Spin0030.avi           |
    | FFCMS2007FFCSD_Animation_Spin0020.pptx    | FFCMS2007FFCSD_Animation_Spin0020.avi           |
    | FFCMS2007FFCSD_Animation_Spin0070.pptx    | FFCMS2007FFCSD_Animation_Spin0070.avi           |
    | FFCMS2007FFCSD_Animation_Spin0080.pptx    | FFCMS2007FFCSD_Animation_Spin0080.avi           |
    | FFCMS2007FFCSD_Animation_Spin0090.pptx    | FFCMS2007FFCSD_Animation_Spin0090.avi           |
