# Csoport: 3
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html

Feature: OOXML MS PowerPoint Emphasis Animation Effects Support in AOO

  Background:
    Given an apache.org account is available to get the sample document

  Scenario: AOOTest-1916 - 75% Amount Transparency Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Transparency0030.pptx is opened in MS PowerPoint 2007
    And it is played by main menu or pressing F5 to observe the animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1915 - 100% Amount Transparency Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Transparency0040.pptx is opened in MS PowerPoint 2007
    And it is played by main menu or pressing F5 to observe the animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1909 - Style Emphasis Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx is opened in MS PowerPoint 2007
    And it is played by main menu or pressing F5 to observe the animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1913 - 50% Amount Transparency Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Transparency0020.pptx is opened in MS PowerPoint 2007
    And it is played by main menu or pressing F5 to observe the animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1912 - 25% Amount Transparency Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Transparency0010.pptx is opened in MS PowerPoint 2007
    And it is played by main menu or pressing F5 to observe the animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1911 - Red Color Teeter Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Teeter0020.pptx is opened in MS PowerPoint 2007
    And it is played by main menu or pressing F5 to observe the animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
