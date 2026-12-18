# Csoport: 27
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1826_Columns_left.html
# Teszt: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-171_PureText-Position.html

Feature: OOXML Support in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario Outline: Check OOXML support for document features
    Given Open the sample document <sample_document> in <application>
    When <action>  
    Then <result>

    Examples:
      | sample_document                                         | application        | action                                                   | result                                                   |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx | MS Word 2007      | Check the following character styles in step 1 and step 2 | It displays same between MS Word and AOO Writer       |
      | FFCMS2007FFCSD_Animation_FlashBulb0010.pptx          | MS PowerPoint 2007 | Play it by main menu (or press F5)                      | It displays same between MS PowerPoint and AOO Impress |

  Scenario Outline: Check font name and position in documents
    Given Open AOO
    When <action>
    Then <result>

    Examples:
      | action                                                       | result                                                 |
      | new a text document                                          | new successfully                                      |
      | input some text, select some and set font name as Times New Roman | setting successfully                                |
      | repeat step 2 for 18 times, and set fontname as Arial Black, Aharoni, Agency FB, Algerian, Andalus, Bodoni MT Black, BatangChe, Britannic Bold, Cooper Black, DaunPenh, Estrangelo Edessa, Wingdings, Rage Italic, Symbol, Tw Cen MT Condensed Extra Bold, Vivaldi, SimSun, Lucida Bright | setting successfully |
      | save to odt, close and reopen to check the fontname of text | same with setting in step 2&3                      |
      | save to doc, close and reopen to check the fontname        | same with setting in step 2&3                      |
      | close AOO                                                   | close successfully                                   |
      | input some text, and set position as superscript           | setting successfully                                  |
      | repeat step 2 for 2 times, and setting pure text position as subscript, normal | setting successfully                      |
      | save to odt, close and reopen to check the pure text position | same with setting in step 2&3                      |
      | save to doc, close and reopen to check the pure text position | same with setting in step 2&3                      |
      | close AOO                                                   | close successfully                                   |
