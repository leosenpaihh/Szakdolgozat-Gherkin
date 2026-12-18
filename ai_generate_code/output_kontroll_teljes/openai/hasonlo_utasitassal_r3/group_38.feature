# Csoport: 38
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html

Feature: Check OOXML(MS PowerPoint) support with various Extrance Animation Effects in AOO

  Background:
    Given I need apache.org account to get sample document

  Scenario Outline: Validate animation effect in AOO
    Given I open the sample document "<document>" in MS PowerPoint 2007
    When I play the document by main menu (or press F5)
    Then I see the animation effect

    Given I open the document in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Examples:
    | document                                        |
    | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx |
    | FFCMS2007FFCSD_Animation_Ascend0010.pptx       |
    | FFCMS2007FFCSD_Animation_Descend0010.pptx      |
    | FFFCMS2007FFCSD_Animation_Crawl0040.pptx       |
    | FFCMS2007FFCSD_Animation_Blinds0010.pptx       |
    | FFCMS2007FFCSD_Animation_Crawl0010.pptx         |
    | FFCMS2007FFCSD_Animation_Blinds0020.pptx       |
