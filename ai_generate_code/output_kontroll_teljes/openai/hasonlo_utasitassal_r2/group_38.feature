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

Feature: OOXML (MS PowerPoint) Support for Animation Effects in AOO

  Background:
    Given I have an apache.org account to access the sample documents

  Scenario Outline: Check OOXML support for different extrance animation effects
    When I open the sample document "<sample_document>" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect
    When I open the same sample document in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Examples:
    | sample_document                                                   |
    | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx                |
    | FFCMS2007FFCSD_Animation_Ascend0010.pptx                       |
    | FFCMS2007FFCSD_Animation_Descend0010.pptx                      |
    | FFFCMS2007FFCSD_Animation_Crawl0040.pptx                       |
    | FFCMS2007FFCSD_Animation_Blinds0010.pptx                       |
    | FFCMS2007FFCSD_Animation_Crawl0010.pptx                        |
    | FFCMS2007FFCSD_Animation_Blinds0020.pptx                       |
