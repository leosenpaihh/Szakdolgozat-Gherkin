# Csoport: 38
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html

Feature: OOXML animation entrance effects support in AOO

Scenario Outline: Verify entrance animation effect support
  Given an apache.org account is available to get the sample document "<sampleDocument>"
  And the sample document "<sampleDocument>" has been opened in MS PowerPoint 2007
  And the animation effect "<animationEffect>" has been played by main menu or by pressing F5 in MS PowerPoint 2007
  When the sample document "<sampleDocument>" is opened in AOO
  Then it can be opened successfully
  And when played by main menu or by pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Examples:
    | sampleDocument                                   | animationEffect                          |
    | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx   | Checkerboard Down Direction              |
    | FFCMS2007FFCSD_Animation_Ascend0010.pptx         | Float in Float Up Direction              |
    | FFCMS2007FFCSD_Animation_Descend0010.pptx        | Float In Float Down Direction            |
    | FFFCMS2007FFCSD_Animation_Crawl0040.pptx         | Crawl From Top Direction                 |
    | FFCMS2007FFCSD_Animation_Blinds0010.pptx         | Blinds Horizontal Direction              |
    | FFCMS2007FFCSD_Animation_Crawl0010.pptx          | Crawl From Bottom Direction              |
    | FFCMS2007FFCSD_Animation_Blinds0020.pptx         | Blinds Vertical Direction                |
