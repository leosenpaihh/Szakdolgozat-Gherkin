# Csoport: 38
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html

Feature: OOXML PowerPoint Animation Support in AOO

  Scenario Outline: Verify entrance animation effect support in AOO
    Given the sample document <filename> is available from the Apache SVN repository
    When I open the document in AOO
    Then the document should open successfully
    And playing the animation should display the same effect as seen in MS PowerPoint 2007

    Examples:
      | filename |
      | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx |
      | FFCMS2007FFCSD_Animation_Ascend0010.pptx |
      | FFCMS2007FFCSD_Animation_Descend0010.pptx |
      | FFFCMS2007FFCSD_Animation_Crawl0040.pptx |
      | FFCMS2007FFCSD_Animation_Blinds0010.pptx |
      | FFCMS2007FFCSD_Animation_Crawl0010.pptx |
      | FFCMS2007FFCSD_Animation_Blinds0020.pptx |
