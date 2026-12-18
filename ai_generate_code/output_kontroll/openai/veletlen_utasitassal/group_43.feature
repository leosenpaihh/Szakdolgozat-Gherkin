# Csoport: 43
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
# Teszt: AOOTest-1833_Column_with_picture.html
# Teszt: AOOTest-1808_Font_effect.html
# Teszt: AOOTest-1809_Font_name.html

Feature: OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Verify OOXML support with specific features in AOO
    When I open the sample document "<document>" in "<application>"
    Then it can be opened successfully
    When I check the following character styles in step 1 and step 2
    Then it displays the same between "<application>" and AOO Writer

    Examples:
      | document                                                    | application           |
      | FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx       | MS PowerPoint 2007    |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx   | MS Word 2007         |
      | FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx        | MS Word 2007         |
      | FFCMS2007FFCSW_CharacterStyle_Font0000.docx              | MS Word 2007         |
