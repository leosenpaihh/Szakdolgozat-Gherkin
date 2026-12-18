# Csoport: 43
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
# Teszt: AOOTest-1833_Column_with_picture.html
# Teszt: AOOTest-1808_Font_effect.html
# Teszt: AOOTest-1809_Font_name.html

Feature: OOXML Support Verification in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check OOXML(MS PowerPoint) support with feature Contrasting Color Basic Emphasis Animation Effect in AOO
    Given I open the sample document FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play the document by main menu or press F5
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML(MS Word) support with feature Underline style in AOO
    Given I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
    When I check the attached screenshot FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg
    When I open it in AOO
    Then it can be opened successfully
    When I check the character styles in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Font effect in AOO
    Given I open the sample documents FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx and FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_effect/) in MS Word 2007
    When I check the attached screenshots FFCMS2007FFCSW_CharacterStyle_FontEffect0000.jpg and FFCMS2007FFCSW_CharacterStyle_FontEffect0010.jpg
    When I open it in AOO
    Then it can be opened successfully
    When I check the character styles in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Font name in AOO
    Given I open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_name/) in MS Word 2007
    When I check the attached screenshot FFCMS2007FFCSW_CharacterStyle_Font0000.jpg
    When I open it in AOO
    Then it can be opened successfully
    When I check the character styles in step 1 and step 2
    Then it displays same between MS Word and AOO Writer
