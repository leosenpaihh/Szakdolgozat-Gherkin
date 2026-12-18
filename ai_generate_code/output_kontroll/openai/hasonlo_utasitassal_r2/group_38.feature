# Csoport: 38
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html

Feature: OOXML Animation Effect Support in AOO

  Background: 
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support for animation effects in AOO
    Given Open the sample document <document> in MS PowerPoint 2007
      When Play it by main menu (or press F5)
      Then See animation effect
    And Open it in AOO
      Then It can be opened successfully
    And Play it by main menu (or press F5)
      Then It displays same between MS PowerPoint and AOO Impress

  Examples:
    | document                                           |
    | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx  |
    | FFCMS2007FFCSD_Animation_Ascend0010.pptx        |
    | FFCMS2007FFCSD_Animation_Descend0010.pptx       |
    | FFFCMS2007FFCSD_Animation_Crawl0040.pptx        |
    | FFCMS2007FFCSD_Animation_Blinds0010.pptx        |
    | FFCMS2007FFCSD_Animation_Crawl0010.pptx         |
    | FFCMS2007FFCSD_Animation_Blinds0020.pptx        |
