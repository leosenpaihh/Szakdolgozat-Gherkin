# Csoport: 198
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
# Teszt: AOOTest-1958_Animation-Extrance-Shape_In_Direction_Circle_Shape_Effect.html

Feature: OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check animation effects in AOO
    When I open the sample document <sample_document> in MS PowerPoint 2007
    And I play it by the main menu (or press F5)
    Then I should see the animation effect as expected
    When I open it in AOO
    Then it can be opened successfully
    When I play it by the main menu (or press F5)
    Then it displays the same animation effect as in MS PowerPoint and AOO Impress

  Examples:
    | sample_document                                     |
    | FFCMS2007FFCSD_Animation_70.pptx                   |
    | FFCMS2007FFCSD_Animation_Circle0010.pptx          |
