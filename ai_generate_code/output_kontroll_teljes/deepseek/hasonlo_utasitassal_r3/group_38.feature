# Csoport: 38
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html

Feature: OOXML Animation Entrance Effect Support in AOO
  Background:
    Given the sample document is available from the Apache SVN repository

  Scenario Outline: Verify entrance animation effect support
    Given the sample document "<document>" is opened in MS PowerPoint 2007
    When the animation effect is played in MS PowerPoint 2007
    And the sample document is opened in AOO
    Then it can be opened successfully
    When the animation effect is played in AOO Impress
    Then it displays the same as MS PowerPoint

    Examples:
      | document |
      | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx |
      | FFCMS2007FFCSD_Animation_Ascend0010.pptx |
      | FFCMS2007FFCSD_Animation_Descend0010.pptx |
      | FFFCMS2007FFCSD_Animation_Crawl0040.pptx |
      | FFCMS2007FFCSD_Animation_Blinds0010.pptx |
      | FFCMS2007FFCSD_Animation_Crawl0010.pptx |
      | FFCMS2007FFCSD_Animation_Blinds0020.pptx |
