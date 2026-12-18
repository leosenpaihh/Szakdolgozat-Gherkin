# Csoport: 198
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
# Teszt: AOOTest-1958_Animation-Extrance-Shape_In_Direction_Circle_Shape_Effect.html

Feature: OOXML Support for Animation Effects in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check Style Emphasis Basic Emphasis Animation Effect in AOO
    Given I open the sample document FFCMS2007FFCSD_Animation_70.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Check Shape In Direction Circle Shape Effect Extrance Animation Effect in AOO
    Given I open the sample document FFCMS2007FFCSD_Animation_Circle0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
