# Csoport: 54
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html

Feature: Check OOXML(MS PowerPoint) support for Basic Emphasis Animation Effects in AOO

  Background:
    Given I have an apache.org account to access the sample documents

  Scenario: Check 100% Amount Transparency Basic Emphasis Animation Effect
    Given I open the sample document "FFCMS2007FFCSD_Animation_Transparency0040.pptx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I see the animation effect
    Given I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Scenario: Check Spin CounterClockwise Direction Quarter Spin Amount Basic Emphasis Animation Effect
    Given I open the sample document "FFCMS2007FFCSD_Animation_Spin0060.pptx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I see the animation effect
    Given I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress
