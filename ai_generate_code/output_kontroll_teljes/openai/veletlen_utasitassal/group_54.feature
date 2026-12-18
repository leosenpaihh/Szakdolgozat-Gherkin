# Csoport: 54
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html

Feature: OOXML Support for Animation Effects in AOO

  Background:
    Given I have an apache.org account to get sample documents

  Scenario Outline: Verify <animationEffect> in AOO
    When I open the sample document <sampleDocument> in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as per the attachment <attachment>
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Examples:
    | animationEffect                                              | sampleDocument                                           | attachment                                    |
    | 100% Amount Transparency Basic Emphasis Animation Effect    | FFCMS2007FFCSD_Animation_Transparency0040.pptx        | FFCMS2007FFCSD_Animation_Transparency0040.avi |
    | Spin CounterClockwise Direction Quarter Spin Amount Effect  | FFCMS2007FFCSD_Animation_Spin0060.pptx                | FFCMS2007FFCSD_Animation_Spin0060.avi         |
