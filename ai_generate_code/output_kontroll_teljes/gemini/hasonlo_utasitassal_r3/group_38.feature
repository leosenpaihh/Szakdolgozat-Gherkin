# Csoport: 38
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html

Feature: OOXML PowerPoint Animation Support in Apache OpenOffice

  Scenario Outline: Verify entrance animation effect compatibility between MS PowerPoint and AOO Impress
    Given I have access to the sample document "<filename>" from the Apache SVN repository
    When I open the document in AOO Impress
    Then the document should be opened successfully
    And playing the animation by pressing F5 should display the same effect as in MS PowerPoint 2007

    Examples:
      | filename                                |
      | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx |
      | FFCMS2007FFCSD_Animation_Ascend0010.pptx      |
      | FFCMS2007FFCSD_Animation_Descend0010.pptx     |
      | FFFCMS2007FFCSD_Animation_Crawl0040.pptx      |
      | FFCMS2007FFCSD_Animation_Blinds0010.pptx      |
      | FFCMS2007FFCSD_Animation_Crawl0010.pptx       |
      | FFCMS2007FFCSD_Animation_Blinds0020.pptx      |
