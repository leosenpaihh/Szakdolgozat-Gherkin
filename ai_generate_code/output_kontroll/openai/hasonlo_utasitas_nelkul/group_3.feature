# Csoport: 3
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html

Feature: Check OOXML(MS PowerPoint) support with various Emphasis Animation Effects in AOO

  Background: 
    Given I need an apache.org account to get the sample documents

  Scenario: 75% Amount Transparency Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Transparency0030.pptx" in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Scenario: 100% Amount Transparency Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Transparency0040.pptx" in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Scenario: Style Emphasis Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx" in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Scenario: 50% Amount Transparency Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Transparency0020.pptx" in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Scenario: 25% Amount Transparency Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Transparency0010.pptx" in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Scenario: Red Color Teeter Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Teeter0020.pptx" in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress
