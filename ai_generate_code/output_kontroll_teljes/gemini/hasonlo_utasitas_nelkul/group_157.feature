# Csoport: 157
# Feltetel: hasonlo_utasitas_nelkul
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

Feature: OOXML PowerPoint Animation Emphasis Spin Support

Background:
  Given I have access to the sample documents from the Apache SVN repository

Scenario Outline: Verify Spin Animation Effect in AOO Impress
  When I open the sample document "<filename>" in MS PowerPoint 2007 and play the animation
  And I open the document "<filename>" in AOO Impress
  Then the animation should play the same as in MS PowerPoint when played via menu or F5
  And the document should be opened successfully in AOO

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
