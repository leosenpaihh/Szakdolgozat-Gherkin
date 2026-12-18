# Csoport: 80
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1952_Animation-Extrance-Center_Revolve_Effect.html
# Teszt: AOOTest-1810_Font_size.html

Feature: Check OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Center Revolve Effect Extrance Animation in MS PowerPoint
    Given I open the sample document "FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When I play the document using the main menu or press F5
    Then I should see the animation effect
    When I open the same document in AOO
    Then it can be opened successfully
    When I play it using the main menu or press F5
    Then it should display the same animation effect as in MS PowerPoint

  Scenario: Font Size Support in MS Word
    Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_size/" in MS Word 2007
    When I check the attached screenshot "FFCMS2007FFCSW_CharacterStyle_FontSize0000.jpg"
    When I open it in AOO
    Then it can be opened successfully
    And I check the following character styles in step 1 and step 2
    Then it should display the same between MS Word and AOO Writer
