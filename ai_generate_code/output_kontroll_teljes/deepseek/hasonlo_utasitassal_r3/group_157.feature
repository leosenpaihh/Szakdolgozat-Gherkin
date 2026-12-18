# Csoport: 157
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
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

Feature: OOXML Spin Emphasis Animation Support in AOO

  Background:
    Given an apache.org account is available to obtain the sample documents
    And the sample documents are located in svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis

  Scenario Outline: Spin emphasis animation effect displays the same in MS PowerPoint 2007 and AOO Impress
    Given the sample document <document> is opened in MS PowerPoint 2007 and played by main menu or F5 to observe the animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or F5 it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document                                          |
      | FFCMS2007FFCSD_Animation_Spin0010.pptx           |
      | FFCMS2007FFCSD_Animation_Spin0020.pptx           |
      | FFCMS2007FFCSD_Animation_Spin0030.pptx           |
      | FFCMS2007FFCSD_Animation_Spin0040.pptx           |
      | FFCMS2007FFCSD_Animation_Spin0050.pptx           |
      | FFCMS2007FFCSD_Animation_Spin0060.pptx           |
      | FFCMS2007FFCSD_Animation_Spin0070.pptx           |
      | FFCMS2007FFCSD_Animation_Spin0080.pptx           |
      | FFCMS2007FFCSD_Animation_Spin0090.pptx           |
      | FFCMS2007FFCSD_Animation_Spin0100.pptx           |
