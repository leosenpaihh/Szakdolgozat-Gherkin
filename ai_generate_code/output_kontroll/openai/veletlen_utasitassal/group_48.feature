# Csoport: 48
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
# Teszt: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html

Feature: OOXML Support for Animation Effects in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML(MS PowerPoint) support with feature <Animation Effect> in AOO
    When I open the sample document <Sample Document> in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Examples:
    | Animation Effect                        | Sample Document                                                  |
    | Style Emphasis Basic Emphasis Animation | FFCMS2007FFCSD_Animation_70.pptx                               |
    | Color Pluse Basic Emphasis Animation    | FFCMS2007FFCSD_Animation_Flicker0010.pptx                      |
