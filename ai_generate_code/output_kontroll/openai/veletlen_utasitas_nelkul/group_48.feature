# Csoport: 48
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
# Teszt: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html

Feature: OOXML Support for Animation Effects in AOO

  Background:
    Given an apache.org account to get the sample document

  Scenario: Check support for Basic Emphasis Animation Effect
    Given I open the sample document "FFCMS2007FFCSD_Animation_70.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I should see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Check support for Color Pluse Basic Emphasis Animation Effect
    Given I open the sample document "FFCMS2007FFCSD_Animation_Flicker0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I should see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
